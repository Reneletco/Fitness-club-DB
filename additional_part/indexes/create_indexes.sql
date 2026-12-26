-- индекс номера телефона клиента
CREATE INDEX IF NOT EXISTS ind_client_phone
ON client USING hash(phone);
 
-- индекс клиентов с действующими абонементами
CREATE INDEX IF NOT EXISTS ind_sub_act
ON subscription(client_id) WHERE status = 'активен';

-- индекс расписания работы залов
CREATE INDEX IF NOT EXISTS ind_hall_time
ON training(hall_id, start_datetime, end_datetime);

-- индекс подсчета посещений по абонементу
CREATE INDEX IF NOT EXISTS ind_visit_count
ON visit(subscription_id);

-- индекс отзывов тренера
CREATE INDEX IF NOT EXISTS ind_rate_trener
ON review(trainer_id, rating);

-- индекс абноменетнов с успешной оплатой
CREATE INDEX IF NOT EXISTS ind_pay_success
ON payment(subscription_id) WHERE status = 'оплачен';