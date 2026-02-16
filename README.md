# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...
graph TD
    User[Applicant] -->|Submits| API[House API]
    API -->|Validates| DB[(Database)]
    DB -->|Confirmed| API
    API -->|Token| User                                                                                                                              graph TD
    subgraph Denver_Engine [The House API]
        A[Applicant] -->|Submits Form| B(Application Controller)
        B -->|Validates Lore| C{Is it Raw or Vogue?}
        C -->|Vogue| D[Save to Application Record]
        C -->|Raw| E[Reject: 'Stop being weird']
        D -->|Success| F[Generate Attention Token]
    end
    
    F -->|Return JSON| A                                                                                                                                         graph TD
    subgraph Boot_Sequence [The Denver Ignition]
        A[rails s] --> B(config.ru)
        B -->|Fails if syntax error| C{Is Code Clean?}
        C -->|No| DSyntaxError: Unmatched '[']
        C -->|Yes| E[Load config/environment.rb]
        E --> F[Initialize Application]
        F --> G[Puma Server Live on 3000]
    end                                                                                                                                       graph TD
    subgraph Client_Layer [The Applicant]
        A[User Interface] -->|Post Application| B[House API]
    end

    subgraph Logic_Layer [The Denver Engine]
        B -->|Initialize| C[config/boot.rb]
        C -->|Load| D[config/application.rb]
        D -->|Route| E[Application Controller]
    end

    subgraph Data_Layer [The Vault]
        E -->|Save| F[(SQLite Database)]
    end    