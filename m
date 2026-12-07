Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652830;
	b=lBM0eUtz7yKFB4u5L2en57P/2/Z6uOKRznGFXLSf/5uGeNSNyBzZtKDoXTwhyp0ojpAo
	 q9c3UWmkC0HM7/DuCxSerUMu1sOD1bxCXwFYpkWt5Ersbl/nOtIQPst4IJFfbJ72Uqp+m
	 UlTFg4/s7+VNFIAMFIByUCTSY8pLJXhfqUOnrD02VeZgbvodvlzYRhlQG0UyGC2yrivrN
	 cIBMyAvLKapVdU6ihOx6MW5QkoHq/KfKmb331zlvMBjvU6BcxPer/rL44ro627mLyPRf2
	 BDTpNzP4M7CKE9c5FxqXjhUd7xtBxanOkUFUqSF+c7BKDHl8p0MRlAxVEnJPJcuH7qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
	b=IbukemnEd1somdzsi0QzLaBQ86mVBVkTJYHrDKKtjDj2Jwzl87qsJGjEhVx3P2x1PEER
	 0Np1rElJiiCqiT0askfGrDZv/KeVyapXY8iK48kmve8FL06Mq0pgIB9BtHbta4ghezN08
	 HRN75dt+JMY6uV7Lmo7yXsfPQXRFjgWR0/u1XvbzwI2g8eOLlBkvPmWfrTUOa2ZU/APMv
	 Wfu1otKEpYO+zgMG89Ec/HapUVoJ5stO5DpKyAenynwc0N6Pgdn7pWLGJa7gZQr8GinJ7
	 TWHAJTsE+YjZk8Y594oSgaIvkcEOIA8rS58rVhku2qVvU38tfp5NbFfZnTo83hg+z2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfQRXpwG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF6B606A32D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 14:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF6B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfQRXpwG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so2598765e9.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 06:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652828; x=1797257628; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=AfQRXpwGlTV50Wx4ey1Bnx99kpaAfnowvbecwsoStGxGB2/wvN1W7/JkkzcDf+DL9y
         lsh+IuecgTGv2QjIcUnEvdqcEMkqo11WSCyt58vTFOwqJuMXLn8xeYq0306eaPzw4aPn
         XY4GvdlxTnw5ot8E+PZ3xRarziWZSPjpV/iL4ziYOvTAFJnLwQl+5Dw9BmKab2opnyVJ
         95UhJciZ9qooJte7AjdxoTT9Gv4HhKQ1fmfsqFZscubKfpuMp+XvEEXTAOTynLIo3ObB
         ixV7MoPL8VdcXGcPBlXkAMR2XWjCeqnR4ew0iMi5bpKztsw47+EtYlk+U6gY2es6Dai5
         B3qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652828; x=1797257628;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kubRkhm0m/C509e3jFutg79S8V4q3DZ3veA8BC3VikM=;
        b=gNyL6Bjzm1wm+2mDMMF/6SrYlCtB5FeG1M2ScxRz1nNLF9/8S1dwl0Ot9Mk5ak5K/g
         kep/6RKv8ewiNCJodJ4qJ6eggmhpz3+oM7s7VTKa2s0APZ9VtKI/CSiCCwF3tOevHi/x
         nOTTsX8DlLlRfwY+fVMwq2SG3c4MgWtoYcoODJC9l5OMoWdAa07XT00qMQCciEEgFh1b
         7XEBVYWCPvd8I5wzGtB9caP3BZ+Uka95NwZssUB9ZvzUL/m0qhr7e5mUbi7IPUOPk9CQ
         2o4tAVrvOFi3fHCpI+O9k8JufcFiRJf0SUQ1X0WzX1qK8XxePGWKFUqXytEt8lthaLOO
         IvjA==
X-Gm-Message-State: APuU4Z/ESxiS+yK5LmQpA/ZTk7IraPVC0Zm9STYILvpOeGyHD6pmgB36
	+zWOlqtvPrB+Qk4XBPxSO7RDzxsuRNXYFBw6hRLnoIXo4D7H3bMn42+DRXjHKiu7
X-Gm-Gg: AZFdTZdHtbCPaHbZteOrZaUuwxNI9ICWxk+BXukyikjKxSkruNaPIn1+A9NPbyfWWvx
	wK1kuFSiiUPpFtpNHIMQwP3Fr/58mtM8AC2IMBQxt6TawqDjIViNoIk+8fDmGX5Si1VbAcQKDFo
	TvWaBSy5HG1L7WrnJUxzsFpPcxjEqeAbARkYSbYsiRFuRT/onOVjf2jBv4/BIYDKgsRFTDgTaLr
	BBZwQm+0yC2ZZkubdHllI2u0U8kontwv8XCRVxj2LOFOcN9sli98zojNMqKyK5Q9cexz438dCgQ
	0Fen62E6pw5kEiNJ55OBuMC2CgxtewX4M7BhQga02IL6f09LTn8sNJRGwAy88BJSOsq+IME7xtz
	JaI3kJ+an1oaoK2OhgJNXhcNtR1dxitW7hQaDggZAPKsnrwETbfFE29Js3qGVMjq4BHKB3NomAe
	9aYJYM0nlhOnbx2ebOlLex/IIoBFGf2Rzrz+Ocb1mBk97QRLG6s7QJcLzPHAc6A2YIBfyn9z3Yu
	BUjJVSbStQXXrBSNpmLvqPzRMKqc6Iw8Ozty3Hy0/h3hhaMfgjY59YgkFHc1bdauEvCypw6p1MI
	uko5kJbxDNqLXyjcUYpaZGStWfGGppYv/+s7/4xBYgjgcWtJCA==
X-Received: by 2002:a05:600c:5d2:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bbf109ba7dmr110200565e9.1.1796652828314;
        Mon, 07 Dec 2026 06:13:48 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3a9:da00:24e5:3777:bcfb:6457])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm299174495e9.2.2026.12.07.06.13.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:48 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com,
	Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v4 02/12] lib/mgmt: Add periodic advertising and PAwR definitions
Date: Mon,  7 Dec 2026 15:13:21 +0100
Message-ID: <20261207141331.389383-3-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207141331.389383-1-rolandschober1968@gmail.com>
References: <20261207141331.389383-1-rolandschober1968@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the MGMT commands and events for periodic advertising and Periodic
Advertising with Responses (PAwR):

 - Add Periodic Advertising Parameters (0x005d)
 - Add Periodic Advertising Data (0x005e)
 - Set Periodic Advertising Subevent Data (0x005f)
 - Periodic Advertising Subevent Data Request event (0x0035)
 - Periodic Advertising Response Report event (0x0036)

Assisted-by: Claude:claude-fable-5-2
---
 lib/bluetooth/mgmt.h | 74 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/lib/bluetooth/mgmt.h b/lib/bluetooth/mgmt.h
index af71be828..450d20afb 100644
--- a/lib/bluetooth/mgmt.h
+++ b/lib/bluetooth/mgmt.h
@@ -838,6 +838,49 @@ struct mgmt_cp_load_conn_subrate {
 	struct mgmt_conn_subrate params[];
 } __packed;
 
+#define MGMT_OP_ADD_PERIODIC_ADV_PARAMS	0x005D
+struct mgmt_cp_add_periodic_adv_params {
+	uint8_t  instance;
+	uint16_t min_interval;
+	uint16_t max_interval;
+	uint8_t  num_subevents;
+	uint8_t  subevent_interval;
+	uint8_t  response_slot_delay;
+	uint8_t  response_slot_spacing;
+	uint8_t  num_response_slots;
+} __packed;
+struct mgmt_rp_add_periodic_adv_params {
+	uint8_t  instance;
+} __packed;
+
+#define MGMT_OP_ADD_PERIODIC_ADV_DATA	0x005E
+struct mgmt_cp_add_periodic_adv_data {
+	uint8_t  instance;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+struct mgmt_rp_add_periodic_adv_data {
+	uint8_t  instance;
+} __packed;
+
+struct mgmt_pa_subevent_data {
+	uint8_t  subevent;
+	uint8_t  response_slot_start;
+	uint8_t  response_slot_count;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+#define MGMT_OP_SET_PA_SUBEVENT_DATA	0x005F
+struct mgmt_cp_set_pa_subevent_data {
+	uint8_t  instance;
+	uint8_t  num_subevents;
+	uint8_t  subevents[];
+} __packed;
+struct mgmt_rp_set_pa_subevent_data {
+	uint8_t  instance;
+} __packed;
+
 #define MGMT_EV_CMD_COMPLETE		0x0001
 struct mgmt_ev_cmd_complete {
 	uint16_t opcode;
@@ -1156,6 +1199,32 @@ struct mgmt_ev_security_level_changed {
 	uint8_t	tlv_data[];
 } __packed;
 
+#define MGMT_EV_PA_SUBEVENT_DATA_REQUEST	0x0035
+struct mgmt_ev_pa_subevent_data_request {
+	uint8_t  instance;
+	uint8_t  subevent_start;
+	uint8_t  subevent_data_count;
+} __packed;
+
+struct mgmt_pa_response {
+	int8_t   tx_power;
+	int8_t   rssi;
+	uint8_t  cte_type;
+	uint8_t  response_slot;
+	uint8_t  data_status;
+	uint8_t  data_len;
+	uint8_t  data[];
+} __packed;
+
+#define MGMT_EV_PA_RESPONSE_REPORT		0x0036
+struct mgmt_ev_pa_response_report {
+	uint8_t  instance;
+	uint8_t  subevent;
+	uint8_t  tx_status;
+	uint8_t  num_responses;
+	uint8_t  responses[];
+} __packed;
+
 static const char *mgmt_op[] = {
 	"<0x0000>",
 	"Read Version",
@@ -1250,6 +1319,9 @@ static const char *mgmt_op[] = {
 	"Mesh Send Cancel",
 	"HCI Cmd Sync",
 	"Load Connection Subrate",
+	"Add Periodic Advertising Parameters",
+	"Add Periodic Advertising Data",
+	"Set Periodic Advertising Subevent Data",
 };
 
 static const char *mgmt_ev[] = {
@@ -1306,6 +1378,8 @@ static const char *mgmt_ev[] = {
 	"Mesh Packet Complete",
 	"Connection Subrate",
 	"Security Level Changed",
+	"Periodic Advertising Subevent Data Request",
+	"Periodic Advertising Response Report",
 };
 
 static const char *mgmt_status[] = {
-- 
2.47.3

