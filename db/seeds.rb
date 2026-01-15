# frozen_string_literal: true

# 개발 환경에서만 시드 데이터 생성
return unless Rails.env.development?

puts "시드 데이터 생성 시작..."
puts "=" * 50

# 기존 데이터 삭제 (개발 환경에서만)
if Rails.env.development?
  puts "\n기존 시드 데이터 정리 중..."
  User.where(email: [
    'student1@test.com', 
    'student2@test.com', 
    'teacher1@test.com', 
    'parent1@test.com', 
    'admin@test.com'
  ]).destroy_all
end

puts "\n📚 테스트 계정 생성 중..."
puts "-" * 50

# 1. 학생 계정들
student1 = User.find_or_create_by!(email: 'student1@test.com') do |u|
  u.password = 'test4123'
  u.password_confirmation = 'test4123'
  u.name = '김민준'
  u.grade = 5
  u.school_name = '새물결초등학교'
  u.class_number = 1
  u.role = :student
  u.student_code = 'STU001'
end
puts "✓ 학생 계정 1: #{student1.email} (#{student1.name}, #{student1.grade}학년)"

student2 = User.find_or_create_by!(email: 'student2@test.com') do |u|
  u.password = 'test4123'
  u.password_confirmation = 'test4123'
  u.name = '이서연'
  u.grade = 6
  u.school_name = '새물결초등학교'
  u.class_number = 2
  u.role = :student
  u.student_code = 'STU002'
end
puts "✓ 학생 계정 2: #{student2.email} (#{student2.name}, #{student2.grade}학년)"

# 2. 교사 계정
teacher = User.find_or_create_by!(email: 'teacher1@test.com') do |u|
  u.password = 'test4123'
  u.password_confirmation = 'test4123'
  u.name = '박선생'
  u.school_name = '새물결초등학교'
  u.role = :teacher
end
puts "✓ 교사 계정: #{teacher.email} (#{teacher.name})"

# 3. 학부모 계정
parent = User.find_or_create_by!(email: 'parent1@test.com') do |u|
  u.password = 'test4123'
  u.password_confirmation = 'test4123'
  u.name = '김학부모'
  u.role = :parent
end
puts "✓ 학부모 계정: #{parent.email} (#{parent.name})"

# 학부모-자녀 연결
if student1.persisted? && parent.persisted?
  ParentChild.find_or_create_by!(parent: parent, child: student1)
  puts "  └─ 자녀 연결: #{student1.name}"
end

# 4. 관리자 계정
admin = User.find_or_create_by!(email: 'admin@test.com') do |u|
  u.password = 'test4123'
  u.password_confirmation = 'test4123'
  u.name = '시스템관리자'
  u.role = :admin
end
puts "✓ 관리자 계정: #{admin.email} (#{admin.name})"

puts "\n📝 시험 및 문제 생성 중..."
puts "-" * 50

# 샘플 시험 생성
exam = Exam.find_or_create_by!(title: '5학년 문해력 진단 평가 (샘플)') do |e|
  e.target_grade = 5
  e.time_limit = 40
  e.status = :published
end
puts "✓ 시험: #{exam.title}"

# 샘플 문제 생성
if exam.questions.empty?
  questions_data = [
    {
      category: '사실적 이해',
      content_html: '<p>다음 글을 읽고 물음에 답하시오.</p><p>햇빛은 식물이 자라는 데 필요한 에너지를 제공합니다. 식물은 광합성을 통해 이산화탄소와 물을 포도당과 산소로 변환합니다.</p><p><strong>질문: 광합성에 필요한 것은 무엇입니까?</strong></p>',
      options: [
        { text: '햇빛과 이산화탄소' },
        { text: '달빛과 질소' },
        { text: '인공조명과 산소' },
        { text: '물과 포도당' }
      ],
      correct_answer: 1,
      score: 10,
      difficulty: 1
    },
    {
      category: '추론적 이해',
      content_html: '<p>다음 글을 읽고 물음에 답하시오.</p><p>민수는 매일 아침 일찍 일어나서 운동을 합니다. 그런데 오늘 아침에는 늦잠을 잤습니다.</p><p><strong>질문: 민수가 오늘 아침에 운동을 했을 가능성은?</strong></p>',
      options: [
        { text: '매우 높다' },
        { text: '보통이다' },
        { text: '낮다' },
        { text: '알 수 없다' }
      ],
      correct_answer: 3,
      score: 15,
      difficulty: 2
    },
    {
      category: '비판적 이해',
      content_html: '<p>다음 광고를 읽고 물음에 답하시오.</p><p>"우리 제품을 사용한 사람들의 100%가 만족했습니다!" (조사 대상: 우리 회사 직원 10명)</p><p><strong>질문: 이 광고의 문제점은 무엇입니까?</strong></p>',
      options: [
        { text: '조사 대상이 너무 적고 편향되어 있다' },
        { text: '광고가 너무 길다' },
        { text: '제품 설명이 부족하다' },
        { text: '가격 정보가 없다' }
      ],
      correct_answer: 1,
      score: 20,
      difficulty: 3
    },
    {
      category: '창의적 이해',
      content_html: '<p>다음 상황을 읽고 물음에 답하시오.</p><p>지구의 중력이 갑자기 절반으로 줄어들었다면 어떤 일이 벌어질까요?</p><p><strong>질문: 가장 타당한 예측은?</strong></p>',
      options: [
        { text: '사람들이 더 높이 점프할 수 있을 것이다' },
        { text: '물이 더 빨리 끓을 것이다' },
        { text: '날씨가 더 추워질 것이다' },
        { text: '낮과 밤의 길이가 달라질 것이다' }
      ],
      correct_answer: 1,
      score: 15,
      difficulty: 2
    },
    {
      category: '어휘력',
      content_html: '<p><strong>"착취"의 의미로 가장 적절한 것은?</strong></p>',
      options: [
        { text: '억지로 빼앗음' },
        { text: '정당하게 분배함' },
        { text: '서로 나누어 가짐' },
        { text: '공평하게 교환함' }
      ],
      correct_answer: 1,
      score: 10,
      difficulty: 1
    }
  ]

  questions_data.each_with_index do |q_data, index|
    Question.create!(
      exam: exam,
      category: q_data[:category],
      content_html: q_data[:content_html],
      options: q_data[:options],
      correct_answer: q_data[:correct_answer],
      score: q_data[:score],
      difficulty: q_data[:difficulty]
    )
    puts "  ✓ 문제 #{index + 1}: #{q_data[:category]}"
  end
end

puts "\n" + "=" * 50
puts "✅ 시드 데이터 생성 완료!"
puts "=" * 50
puts "\n📋 테스트 계정 정보:"
puts "-" * 50
puts "🎓 학생 계정:"
puts "   • student1@test.com / test4123 (김민준, 5학년)"
puts "   • student2@test.com / test4123 (이서연, 6학년)"
puts "\n👨‍🏫 교사 계정:"
puts "   • teacher1@test.com / test4123 (박선생)"
puts "\n👪 학부모 계정:"
puts "   • parent1@test.com / test4123 (김학부모)"
puts "\n⚙️  관리자 계정:"
puts "   • admin@test.com / test4123 (시스템관리자)"
puts "\n" + "=" * 50

