# Historical Institutions and Culture in India: Mughal Revenue Data and Folklore

Two related projects in political economy and the economics of institutions. Both ask how historical institutions and inherited cultural traits shape economic outcomes in India.

---

## 1. Mughal and British land-revenue institutions (`ain-i-akbari/`)

**Context.** Banerjee and Iyer (2005, *AER*) show that Indian districts where the British gave property rights in land to landlords (*zamindari*) have lower agricultural investment and productivity, and worse public goods, than districts where rights went to cultivators. A natural question is how much of this reflects institutions the British *inherited*. The Mughal revenue system, recorded in Abul Fazl's *Ain-i-Akbari* (c. 1595), already had a layer of zamindar intermediaries whose share of the land revenue varied widely across regions.

**What this does.** The *Ain-i-Akbari* revenue statistics are digitised at the level of the *mahal* (the smallest revenue unit), organised by *sarkar* and *subah*, to measure the strength of pre-colonial intermediaries. The aim is to link them to British-era land-tenure systems.

| File | Contents |
|---|---|
| `Ain I Akbari Dataset.xlsx` | Hand-compiled mahal-level dataset: subah, sarkar, mahal; measured area (*bighas-biswas*); revenue (*jama*, in *dams*); *suyurghal* (revenue exemptions); castes of the zamindars; zamindar expenditure as a % of land revenue; revenue per bigha of cultivated and mapped area |
| `Mughal and British Institutions Project.do` | Imports and cleans the dataset (renaming, labelling, trimming, encoding sarkars), saves `Final_Ain_I_Akbari_Data.dta`, and plots the distribution of zamindar expenditure as a share of land revenue across subahs (Agra, Allahabad, Awadh, Malwa) |
| `Final_Ain_I_Akbari_Data.dta` | Cleaned Stata dataset |

*Joint work with Sanjana.*

**Primary sources:** H. S. Jarrett (trans.), *The Ain-i-Akbari of Abul Fazl 'Allami*, Vol. 2; Irfan Habib, *An Atlas of the Mughal Empire*; Desai (1978), "Population and Standards of Living in Akbar's Time: A Second Look".

---

## 2. Folklore, trust and gender norms (`folklore-extension/`)

**Context.** Michalopoulos and Xue (2021, *QJE*), "Folklore", code thousands of folklore motifs from Berezkin's catalogue and show that the content of a society's oral tradition reflects and predicts its cultural traits, such as trust, attitudes to risk and gender roles. This extension builds on their replication data.

**What this does.** `Pol_Extension_Trial.ipynb` (Python: `pandas`, `pyreadstat`, `scipy`, `statsmodels`, `matplotlib`, `seaborn`):

- builds country-level folklore indices: a **trust score** (are tricksters and cheaters punished or rewarded?), a **risk-taking score** and a **male-dominance bias**, plus an entropy-based consistency check on the trickster-motif shares;
- standardises and combines them into a **"progressive folklore" index** and ranks countries;
- looks at the **Indian ethnic groups** in Berezkin's catalogue to place India within the cross-country patterns;
- relates the indices to each other and to female labour-force participation.

`figures/` holds the resulting correlation plots (trust vs. risk-taking, male bias vs. trust, male bias vs. risk-taking, female labour-force participation vs. trust) and a fixed-effects plot of male bias against female labour-force participation. `Extension_Pol_Presentation.do` installs the Stata packages used by the original replication files (`lassopack`, `ranktest`, `acreg`, `geonear`, `geodist`, `binscatter`).

**Data:** the Folklore replication package (Michalopoulos & Xue, 2021) is not included here. Download it from the authors' replication archive and point the notebook's file paths to its `Original_Files/` folder.
