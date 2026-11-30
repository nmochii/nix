# Appended to the toolbar after users/<name>.nix's own folders.
{
  config,
  lib,
  ...
}:
lib.mkIf config.my.work.olfeo.enable {
  my.user.bookmarks.firefox = lib.mkAfter [
    {
      name = "work";
      bookmarks = [
        {
          name = "zulip";
          url = "https://chat.olfeo.com/#all_messages";
        }
        {
          name = "teams";
          url = "https://teams.cloud.microsoft";
        }
        {
          name = "gather";
          url = "https://app.v2.gather.town/app/ekinops-olfeo-861c77f0-1261-46aa-ae2e-abeea378dae7";
        }
        {
          name = "outlook";
          url = "https://outlook.office.com/mail/";
        }
        {
          name = "gitlab";
          url = "https://gitlab.olfeo.tech";
        }
        {
          name = "jira";
          url = "https://olfeo.atlassian.net/jira/software/c/projects/DT/boards/38";
        }
        {
          name = "lucca";
          url = "https://ekinops.ilucca.net/hello/";
        }
        {
          name = "wiki";
          url = "https://wiki.olfeo.tech/fr/home";
        }
        {
          name = "octopussy";
          url = "https://octopussy.lan.olfeo.com/actions/batch";
        }
        {
          name = "nexus api";
          url = "https://api.oem.olfeo.eu/login";
        }
        {
          name = "feedboard";
          url = "https://feedboard.lan.olfeo.com";
        }
        {
          name = "grafana";
          url = "https://metrics.tools.ovh.olfeo.com/admin";
        }
        {
          name = "figma";
          url = "https://www.figma.com/design/VFgObCkbLboLhxvbDhBVig/Octopussy?node-id=346-3005&m=dev";
        }
        {
          name = "sciforma";
          url = "https://ekinops.sciforma.net/sciforma/";
        }
        {
          name = "sharepoint";
          url = "https://ekinops.sharepoint.com/sites/OLFEODBOEMProject/Shared%20Documents/Forms/AllItems.aspx";
        }
      ];
    }
  ];
}
