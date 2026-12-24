import '../../models/game_models.dart';

/// 36 Logical Riddles & Brain Teasers (12 Easy, 12 Medium, 12 Hard).
const List<LogicRiddle> riddleQuestionsData = [
  // ================= EASY (12) =================
  LogicRiddle(
    id: 'rid_e1',
    difficulty: Difficulty.easy,
    category: 'Math Riddle',
    question:
        'I am a two-digit number. My tens digit is 3 and my ones digit is twice my tens digit. What number am I?',
    options: ['36', '63', '32', '26'],
    correctIndex: 0,
    strategyHint: 'Find the ones digit first by multiplying the tens digit by 2.',
    explanation: 'Tens digit = 3. Ones digit = 3 × 2 = 6. Together they make 36.',
  ),
  LogicRiddle(
    id: 'rid_e2',
    difficulty: Difficulty.easy,
    category: 'Word Logic',
    question:
        'What has hands and a face, but cannot clap or smile?',
    options: ['A robot', 'A clock', 'A book', 'A mirror'],
    correctIndex: 1,
    strategyHint: 'Think of an everyday object that tells time.',
    explanation: 'A clock has a face and hour/minute hands.',
  ),
  LogicRiddle(
    id: 'rid_e3',
    difficulty: Difficulty.easy,
    category: 'Math Riddle',
    question:
        'Maya has 4 apples. She gives 1 to Leo and buys 5 more. How many apples does she have now?',
    options: ['6', '7', '8', '9'],
    correctIndex: 2,
    strategyHint: 'Go step by step: subtract first, then add.',
    explanation: '4 - 1 = 3 apples, then 3 + 5 = 8 apples.',
  ),
  LogicRiddle(
    id: 'rid_e4',
    difficulty: Difficulty.easy,
    category: 'Brain Teaser',
    question:
        'If you overtake the person in 2nd place in a race, what place are you in now?',
    options: ['1st place', '2nd place', '3rd place', '4th place'],
    correctIndex: 1,
    strategyHint: 'You passed the runner who was in 2nd place, not the leader in 1st.',
    explanation: 'Taking 2nd place’s spot puts you in 2nd place!',
  ),
  LogicRiddle(
    id: 'rid_e5',
    difficulty: Difficulty.easy,
    category: 'Logic',
    question:
        'All cats like naps. Whiskers is a cat. Which statement must be true?',
    options: [
      'Whiskers likes naps',
      'Whiskers is a dog',
      'All animals are cats',
      'Whiskers never sleeps',
    ],
    correctIndex: 0,
    strategyHint: 'Apply the general rule directly to Whiskers.',
    explanation: 'Since all cats like naps and Whiskers is a cat, Whiskers likes naps.',
  ),
  LogicRiddle(
    id: 'rid_e6',
    difficulty: Difficulty.easy,
    category: 'Math Riddle',
    question:
        'Which weighs more: 1 kilogram of feathers or 1 kilogram of rocks?',
    options: [
      '1 kg of rocks',
      '1 kg of feathers',
      'They weigh the same',
      'Cannot be compared',
    ],
    correctIndex: 2,
    strategyHint: 'Pay attention to the unit number given for both items.',
    explanation: 'Both weigh exactly 1 kilogram, so they weigh the same!',
  ),
  LogicRiddle(
    id: 'rid_e7',
    difficulty: Difficulty.easy,
    category: 'Brain Teaser',
    question:
        'What gets wetter the more it dries?',
    options: ['A sponge', 'A towel', 'A river', 'A raincoat'],
    correctIndex: 1,
    strategyHint: 'Think about what you use after washing your hands.',
    explanation: 'A towel absorbs water as it dries things, so it gets wetter.',
  ),
  LogicRiddle(
    id: 'rid_e8',
    difficulty: Difficulty.easy,
    category: 'Math Riddle',
    question:
        'I am an odd number. Take away one letter from my name and I become even. What number am I?',
    options: ['Five', 'Seven', 'Nine', 'Eleven'],
    correctIndex: 1,
    strategyHint: 'Spell out each option and remove its first letter.',
    explanation: 'Remove the "S" from "Seven" and you get "even"!',
  ),
  LogicRiddle(
    id: 'rid_e9',
    difficulty: Difficulty.easy,
    category: 'Logic',
    question:
        'Tom is taller than Sam. Sam is taller than Ben. Who is the shortest?',
    options: ['Tom', 'Sam', 'Ben', 'All same height'],
    correctIndex: 2,
    strategyHint: 'Order them from tallest to shortest: Tom > Sam > ...',
    explanation: 'Tom > Sam > Ben, so Ben is the shortest.',
  ),
  LogicRiddle(
    id: 'rid_e10',
    difficulty: Difficulty.easy,
    category: 'Math Riddle',
    question:
        'How many sides do 3 triangles and 1 square have in total?',
    options: ['11', '12', '13', '14'],
    correctIndex: 2,
    strategyHint: 'Multiply 3 triangles × 3 sides, then add 4 sides for the square.',
    explanation: '(3 × 3) + 4 = 9 + 4 = 13 sides.',
  ),
  LogicRiddle(
    id: 'rid_e11',
    difficulty: Difficulty.easy,
    category: 'Brain Teaser',
    question:
        'What has keys that open no locks, space but no room, and lets you enter without going inside?',
    options: ['A piano', 'A keyboard', 'A map', 'A house'],
    correctIndex: 1,
    strategyHint: 'Look at a computer or laptop.',
    explanation: 'A computer keyboard has keys, a Space bar, and an Enter key.',
  ),
  LogicRiddle(
    id: 'rid_e12',
    difficulty: Difficulty.easy,
    category: 'Math Riddle',
    question:
        'A bus leaves with 12 kids. At the first stop, 4 get off and 2 get on. How many kids are on the bus?',
    options: ['8', '10', '12', '14'],
    correctIndex: 1,
    strategyHint: 'Start at 12, subtract 4, then add 2.',
    explanation: '12 - 4 + 2 = 10 kids.',
  ),

  // ================= MEDIUM (12) =================
  LogicRiddle(
    id: 'rid_m1',
    difficulty: Difficulty.medium,
    category: 'Math Riddle',
    question:
        'A farmer has 15 sheep. All but 8 run away. How many sheep are left with the farmer?',
    options: ['7', '8', '15', '23'],
    correctIndex: 1,
    strategyHint: 'Read "all but 8" carefully — that tells you how many stayed!',
    explanation: '"All but 8" means 8 sheep stayed behind.',
  ),
  LogicRiddle(
    id: 'rid_m2',
    difficulty: Difficulty.medium,
    category: 'Logic',
    question:
        'Three friends (Ava, Mia, Zoe) wear Red, Blue, and Green shirts. Ava does not wear Red or Blue. Mia does not wear Red. What color does Zoe wear?',
    options: ['Red', 'Blue', 'Green', 'Yellow'],
    correctIndex: 0,
    strategyHint: 'Start with Ava: only one color is left for her, then eliminate that for Mia.',
    explanation: 'Ava must wear Green. Mia cannot wear Red or Green, so Mia wears Blue. Thus Zoe wears Red.',
  ),
  LogicRiddle(
    id: 'rid_m3',
    difficulty: Difficulty.medium,
    category: 'Math Riddle',
    question:
        'I think of a number, multiply it by 3, and add 4. The result is 19. What was my number?',
    options: ['3', '4', '5', '6'],
    correctIndex: 2,
    strategyHint: 'Work backward: subtract 4 from 19, then divide by 3.',
    explanation: '19 - 4 = 15, and 15 ÷ 3 = 5.',
  ),
  LogicRiddle(
    id: 'rid_m4',
    difficulty: Difficulty.medium,
    category: 'Brain Teaser',
    question:
        'If 5 machines take 5 minutes to make 5 widgets, how long would 10 machines take to make 10 widgets?',
    options: ['1 minute', '5 minutes', '10 minutes', '50 minutes'],
    correctIndex: 1,
    strategyHint: 'Find how long ONE machine takes to make ONE widget.',
    explanation: 'Each machine makes 1 widget in 5 minutes, so 10 machines working together make 10 widgets in 5 minutes.',
  ),
  LogicRiddle(
    id: 'rid_m5',
    difficulty: Difficulty.medium,
    category: 'Math Riddle',
    question:
        'What is the sum of the first five counting numbers (1 + 2 + 3 + 4 + 5)?',
    options: ['12', '14', '15', '18'],
    correctIndex: 2,
    strategyHint: 'Pair numbers from the ends: (1 + 5) + (2 + 4) + 3.',
    explanation: '1 + 2 + 3 + 4 + 5 = 15.',
  ),
  LogicRiddle(
    id: 'rid_m6',
    difficulty: Difficulty.medium,
    category: 'Logic',
    question:
        'Today is Wednesday. What day of the week will it be 10 days from today?',
    options: ['Friday', 'Saturday', 'Sunday', 'Monday'],
    correctIndex: 1,
    strategyHint: '7 days from Wednesday is Wednesday again. Count 3 more days!',
    explanation: '10 = 7 + 3. Three days after Wednesday is Saturday.',
  ),
  LogicRiddle(
    id: 'rid_m7',
    difficulty: Difficulty.medium,
    category: 'Brain Teaser',
    question:
        'A lily pad doubles in size every day. If it covers a pond in 20 days, on which day did it cover HALF the pond?',
    options: ['Day 10', 'Day 15', 'Day 18', 'Day 19'],
    correctIndex: 3,
    strategyHint: 'Think backward one day from Day 20!',
    explanation: 'Since it doubles every day, it was half-covered the day before Day 20 — Day 19.',
  ),
  LogicRiddle(
    id: 'rid_m8',
    difficulty: Difficulty.medium,
    category: 'Math Riddle',
    question:
        'A rectangle has a perimeter of 24 cm and a width of 4 cm. What is its length?',
    options: ['6 cm', '8 cm', '10 cm', '12 cm'],
    correctIndex: 1,
    strategyHint: 'Perimeter = 2 × (length + width). Divide 24 by 2 first.',
    explanation: 'Half-perimeter = 12 cm. Length = 12 - 4 = 8 cm.',
  ),
  LogicRiddle(
    id: 'rid_m9',
    difficulty: Difficulty.medium,
    category: 'Logic',
    question:
        'There are 4 siblings: North, East, South, and what is the 4th sibling’s name?',
    options: ['West', 'Northwest', 'Cannot tell', 'Center'],
    correctIndex: 2,
    strategyHint: 'Don’t assume a pattern where a question asks for a real name!',
    explanation: 'Only three names are given; the 4th sibling could have any name (unless stated).',
  ),
  LogicRiddle(
    id: 'rid_m10',
    difficulty: Difficulty.medium,
    category: 'Math Riddle',
    question:
        'In a bag of 12 marbles, half are blue, a quarter are red, and the rest are green. How many are green?',
    options: ['2', '3', '4', '6'],
    correctIndex: 1,
    strategyHint: 'Calculate 1/2 of 12 and 1/4 of 12, then subtract both from 12.',
    explanation: 'Blue = 6, Red = 3, so Green = 12 - 6 - 3 = 3.',
  ),
  LogicRiddle(
    id: 'rid_m11',
    difficulty: Difficulty.medium,
    category: 'Brain Teaser',
    question:
        'You see a boat filled with people, yet there isn’t a single person on board. How is that possible?',
    options: [
      'They are ghosts',
      'Everyone on board is married',
      'The boat is underwater',
      'It is a toy boat',
    ],
    correctIndex: 1,
    strategyHint: 'Think about the double meaning of the word "single".',
    explanation: 'Everyone on the boat is married — so nobody is "single"!',
  ),
  LogicRiddle(
    id: 'rid_m12',
    difficulty: Difficulty.medium,
    category: 'Math Riddle',
    question:
        'What time is 2 hours and 45 minutes after 11:30 AM?',
    options: ['1:15 PM', '2:00 PM', '2:15 PM', '2:30 PM'],
    correctIndex: 2,
    strategyHint: 'Add 2 hours first (1:30 PM), then add 45 minutes.',
    explanation: '11:30 AM + 2h = 1:30 PM. 1:30 PM + 45m = 2:15 PM.',
  ),

  // ================= HARD (12) =================
  LogicRiddle(
    id: 'rid_h1',
    difficulty: Difficulty.hard,
    category: 'Math Riddle',
    question:
        'A bat and a ball together cost \$1.10. The bat costs \$1.00 more than the ball. How much does the ball cost?',
    options: ['\$0.10', '\$0.05', '\$0.15', '\$0.01'],
    correctIndex: 1,
    strategyHint: 'If the ball were \$0.10, the bat would be \$1.10 and the total would be \$1.20!',
    explanation: 'Ball = \$0.05, Bat = \$1.05. Total = \$1.10 and difference = \$1.00.',
  ),
  LogicRiddle(
    id: 'rid_h2',
    difficulty: Difficulty.hard,
    category: 'Logic',
    question:
        'You have two ropes that each take exactly 60 minutes to burn from end to end, but they burn unevenly. How can you measure 45 minutes?',
    options: [
      'Burn one rope halfway',
      'Light Rope A at both ends and Rope B at one end; when A finishes, light B’s other end',
      'Cut one rope into 4 equal pieces',
      'It is impossible',
    ],
    correctIndex: 1,
    strategyHint: 'Lighting a 60-min rope at BOTH ends makes it finish in 30 minutes!',
    explanation: 'Rope A burns out in 30 min. At that moment Rope B has 30 min left; lighting its other end cuts that remaining 30 min in half (15 min). Total = 45 min.',
  ),
  LogicRiddle(
    id: 'rid_h3',
    difficulty: Difficulty.hard,
    category: 'Math Riddle',
    question:
        'How many times does the digit 9 appear in all whole numbers from 1 to 100?',
    options: ['10', '11', '19', '20'],
    correctIndex: 3,
    strategyHint: 'Count the 9s in the ones place (9, 19, ..., 99) AND the 9s in the tens place (90–99).',
    explanation: '10 times in the ones place + 10 times in the tens place (90–99) = 20 times.',
  ),
  LogicRiddle(
    id: 'rid_h4',
    difficulty: Difficulty.hard,
    category: 'Logic',
    question:
        'A snail climbs 3 meters up a 10-meter well each day, then slips back 2 meters each night. On which day does it reach the top?',
    options: ['Day 7', 'Day 8', 'Day 9', 'Day 10'],
    correctIndex: 1,
    strategyHint: 'After 7 full days+nights it is at 7 meters. What happens on Day 8 before nightfall?',
    explanation: 'Net gain is 1 m/day for 7 days = 7 m. On Day 8 it climbs 3 m to reach 10 m and escapes!',
  ),
  LogicRiddle(
    id: 'rid_h5',
    difficulty: Difficulty.hard,
    category: 'Brain Teaser',
    question:
        'Three boxes are labeled "Apples", "Oranges", and "Mixed". ALL labels are wrong! You may pick one fruit from one box. Which box should you pick from?',
    options: [
      'The box labeled "Apples"',
      'The box labeled "Oranges"',
      'The box labeled "Mixed"',
      'You need to check two boxes',
    ],
    correctIndex: 2,
    strategyHint: 'Since "Mixed" is wrong, that box MUST contain only one kind of fruit!',
    explanation: 'Pick from "Mixed": if you pull an Apple, it is the Apples box, forcing "Oranges" to be Mixed and "Apples" to be Oranges.',
  ),
  LogicRiddle(
    id: 'rid_h6',
    difficulty: Difficulty.hard,
    category: 'Math Riddle',
    question:
        'Two fathers and two sons go fishing. Each catches 1 fish, yet only 3 fish are caught. How?',
    options: [
      'One fish swam away',
      'There are only 3 people: grandfather, father, and son',
      'One person caught 2 fish',
      'They shared a fish',
    ],
    correctIndex: 1,
    strategyHint: 'Can one person be both a father and a son at the same time?',
    explanation: 'Grandfather (father), Father (both father and son), and Son = 3 people total.',
  ),
  LogicRiddle(
    id: 'rid_h7',
    difficulty: Difficulty.hard,
    category: 'Logic',
    question:
        'In a room of 5 students, each student shakes hands with every other student exactly once. How many handshakes happen?',
    options: ['5', '10', '15', '20'],
    correctIndex: 1,
    strategyHint: 'Student 1 shakes 4 hands, Student 2 shakes 3 new hands, Student 3 shakes 2...',
    explanation: '4 + 3 + 2 + 1 = 10 unique handshakes.',
  ),
  LogicRiddle(
    id: 'rid_h8',
    difficulty: Difficulty.hard,
    category: 'Math Riddle',
    question:
        'If 2 cats catch 2 mice in 2 minutes, how many cats are needed to catch 6 mice in 6 minutes?',
    options: ['2 cats', '3 cats', '6 cats', '12 cats'],
    correctIndex: 0,
    strategyHint: 'Find how many mice 1 cat catches in 2 minutes, then in 6 minutes.',
    explanation: '1 cat catches 1 mouse in 2 min, so 1 cat catches 3 mice in 6 min. Thus 2 cats catch 6 mice in 6 min!',
  ),
  LogicRiddle(
    id: 'rid_h9',
    difficulty: Difficulty.hard,
    category: 'Logic',
    question:
        'If A = 1, B = 2, C = 3 ... Z = 26, what is the sum of the letters in the word "CAB"?',
    options: ['5', '6', '7', '8'],
    correctIndex: 1,
    strategyHint: 'Find each letter’s position in the alphabet and add them.',
    explanation: 'C (3) + A (1) + B (2) = 6.',
  ),
  LogicRiddle(
    id: 'rid_h10',
    difficulty: Difficulty.hard,
    category: 'Math Riddle',
    question:
        'I am a 3-digit number. My hundreds digit is 4, my tens digit is 0, and the sum of all my digits is 11. What number am I?',
    options: ['405', '407', '416', '470'],
    correctIndex: 1,
    strategyHint: 'Subtract 4 and 0 from 11 to find the ones digit.',
    explanation: '11 - 4 - 0 = 7, so the number is 407.',
  ),
  LogicRiddle(
    id: 'rid_h11',
    difficulty: Difficulty.hard,
    category: 'Logic',
    question:
        'Four runners finish a race. Nina beat Liam. Omar finished right behind Liam. Priya finished ahead of Nina. Who won 1st place?',
    options: ['Nina', 'Liam', 'Omar', 'Priya'],
    correctIndex: 3,
    strategyHint: 'Build the chain from first to last: Priya > Nina > Liam > Omar.',
    explanation: 'Priya > Nina > Liam > Omar, so Priya came in 1st.',
  ),
  LogicRiddle(
    id: 'rid_h12',
    difficulty: Difficulty.hard,
    category: 'Math Riddle',
    question:
        'A clock shows 3:15. What is the angle between the hour hand and the minute hand?',
    options: ['0°', '7.5°', '15°', '22.5°'],
    correctIndex: 1,
    strategyHint: 'At 3:15 the minute hand is at 3, but the hour hand has moved 1/4 of the way toward 4!',
    explanation: 'Each hour mark is 30°. In 15 min (1/4 hour), the hour hand moves 30° ÷ 4 = 7.5°.',
  ),
];
