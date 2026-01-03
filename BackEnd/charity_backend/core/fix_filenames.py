import os
from django.core.management.base import BaseCommand
from django.conf import settings
from core.models import HelpRequest

class Command(BaseCommand):
    help = "Fix filenames in HelpRequest documents by replacing spaces with underscores"

    def handle(self, *args, **options):
        media_root = settings.MEDIA_ROOT
        updated = 0

        for req in HelpRequest.objects.exclude(document="").exclude(document__isnull=True):
            old_path = os.path.join(media_root, req.document.name)

            # Replace spaces with underscores
            new_name = req.document.name.replace(" ", "_")
            new_path = os.path.join(media_root, new_name)

            if old_path != new_path and os.path.exists(old_path):
                os.rename(old_path, new_path)  # rename file on disk
                req.document.name = new_name   # update DB reference
                req.save(update_fields=["document"])
                updated += 1
                self.stdout.write(self.style.SUCCESS(f"Fixed: {req.document.name}"))

        self.stdout.write(self.style.SUCCESS(f" Done! {updated} documents fixed."))
