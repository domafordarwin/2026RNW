# frozen_string_literal: true

# 개발 환경에서만 시드 데이터 생성
return unless Rails.env.development?

puts "시드 데이터 생성 시작..."

# 테스트 사용자 생성
user = User.find_or_create_by!(email: 'student@test.com') do |u|
  u.password = 'password123'
  u.password_confirmation = 'password123'
  u.name = '테스트 학생'
  u.grade = 5
  u.school_name = '테스트 초등학교'
  u.class_number = 1
  u.role = :student
end
puts "✓ 테스트 사용자 생성: #{user.email}"

# 교사 계정 생성
teacher = User.find_or_create_by!(email: 'teacher@test.com') do |u|
  u.password = 'password123'
  u.password_confirmation = 'password123'
  u.name = '테스트 교사'
  u.grade = nil
  u.school_name = '테스트 초등학교'
  u.role = :teacher
end
puts "✓ 교사 계정 생성: #{teacher.email}"

# 샘플 시험 생성
exam = Exam.find_or_create_by!(title: '5학년 문해력 진단 평가 (샘플)') do |e|
  e.target_grade = 5
  e.time_limit = 40
  e.status = :published
end
puts "✓ 시험 생성: #{exam.title}"

# 샘플 문제 생성
if exam.questions.empty?
  [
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
  ].each_with_index do |q_data, index|
    Question.create!(
      exam: exam,
      category: q_data[:category],
      content_html: q_data[:content_html],
      options: q_data[:options],
      correct_answer: q_data[:correct_answer],
      score: q_data[:score],
      difficulty: q_data[:difficulty]
    )
    puts "  ✓ 문제 #{index + 1} 생성: #{q_data[:category]}"
  end
end

puts "\n시드 데이터 생성 완료!"
puts "테스트 계정:"
puts "  학생: student@test.com / password123"
puts "  교사: teacher@test.com / password123"
