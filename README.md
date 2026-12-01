# PurpleLab

Laboratorio di purple teaming automatizzato su Microsoft Azure,
realizzato per il corso di Cloud Computing (a.a. 2026/27).

## Idea

Un'applicazione web volutamente vulnerabile viene attaccata in modo
automatico. Un sistema di rilevamento e risposta analizza i log, riconosce
l'attacco e reagisce da solo. Per ogni scenario vengono misurati il tempo
di rilevamento (MTTD) e di risposta (MTTR). Lo stesso attacco viene
eseguito su due configurazioni (permessi larghi e permessi minimi) per
mostrare l'effetto del principio del privilegio minimo.

L'intero ambiente è definito come codice (Terraform) e può essere creato
e distrutto con un comando.

## Servizi Azure previsti

Container Apps (e Jobs), Key Vault, Log Analytics e Application Insights,
Azure Functions, Cosmos DB, Microsoft Entra ID (managed identity e RBAC).

## Stato del progetto

In sviluppo.

## Avvertenze

- L'applicazione in `target-app/` è vulnerabile di proposito. Non va
  deployata né esposta al di fuori di un ambiente di laboratorio isolato.
- Tutti i test vanno eseguiti solo su risorse di proprietà di chi li esegue,
  nella propria sottoscrizione, senza attacchi DoS e senza credenziali di terzi.
- Questo repository non contiene segreti, chiavi o identificativi di
  sottoscrizione.
