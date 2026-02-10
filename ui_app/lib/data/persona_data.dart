class Persona {
  final String name;
  final String description;
  final String imageAsset;
  final String personaKey; // For Gemini AI

  Persona({
    required this.name,
    required this.description,
    required this.imageAsset,
    required this.personaKey,
  });
}

// Persona list
final List<Persona> personas = [
  Persona(
    name: 'Rizal History',
    description: 'Learn about Jose Rizal & Philippine history',
    imageAsset:
        'https://blogger.googleusercontent.com/img/b/R29vZ2xl/AVvXsEhNajussvu8smdLAofzAbw-da6xDc-9Wo9ojlBYEMCJuWmlRUt1_x9KLILWDCcB3i-lSYWZTVli7xafNBZpE-_Wbi_Dxfe3uB7AGR6ysbXadKLN-aLTK9NYWs_ndcgupXXYM5JrhG3OjXcV1IjyEfkKD4WOl2AnFIqeKzp0bV0XP9atq9Ng6FHJsuYyELuO/s2400/hh.jpg',
    personaKey: 'rizal_history_final',
  ),
  Persona(
    name: 'Sports Expert',
    description: 'Get sports news and advice',
    imageAsset: 'assets/images/personas/sports_expert.png',
    personaKey: 'sports_expert',
  ),
  Persona(
    name: 'Writing Assistant',
    description: 'Improve your writing & grammar',
    imageAsset: 'assets/images/personas/writing_assistant.png',
    personaKey: 'writing_assistant',
  ),
  Persona(
    name: 'Tech Expert',
    description: 'Programming & tech guidance',
    imageAsset: 'assets/images/personas/tech_expert.png',
    personaKey: 'tech_expert',
  ),
  Persona(
    name: 'General AI',
    description: 'Ask anything!',
    imageAsset: 'assets/images/personas/general_ai.png',
    personaKey: 'general_ai',
  ),
];
