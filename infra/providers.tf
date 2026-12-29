# Credenziali e sottoscrizione arrivano da "az login":
# nessun identificativo va scritto nel codice.
provider "azurerm" {
  # Dalla versione 5 il provider non registra più da solo i servizi Azure:
  # elenco solo quelli che uso davvero.
  resource_providers_to_register = [
    "Microsoft.OperationalInsights", # Log Analytics
    "Microsoft.Insights",            # Application Insights
    "Microsoft.AlertsManagement",    # regola che Azure abbina ad Application Insights
  ]

  features {
    resource_group {
      # Application Insights crea da solo alcune risorse di avviso che Terraform
      # non conosce. Senza questa opzione bloccherebbero "terraform destroy".
      prevent_deletion_if_contains_resources = false
    }

    log_analytics_workspace {
      # Elimina subito il workspace, senza periodo di recupero: un nuovo deploy
      # non deve ritrovare i log delle esecuzioni precedenti.
      permanently_delete_on_destroy = true
    }
  }
}
