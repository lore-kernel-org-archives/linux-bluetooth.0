Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717718;
	b=u2Bq3ynf3gsjSEePElUBJz0JlEJ9b4JAXjPWtLYqiZNG1KrqB22D7wlTUSeIARhte8Qh
	 894djufVTOqH0jaVCOSojwtNhBS/on2/i5RL4S7G/OWA9YzNlRAsBDcBVe8ubbRGu5jw1
	 8i2B67VafjsDXFYTXfkyrCAosT8vjIS/ozb1Pbd2qc92etze9suVhTPz99rYgThuw5Vzk
	 vXavwGiy6w8bi2kfTNNvcVkJmM9AmSMYIMuBwz+273qxa1rYi88g0esTYzi1se3HS7Gjl
	 8aHYWWWNJUNRfKJJsVxDP/s2mCCM3kKXdbDxaf9SpDvofPoohfTfQd7rRNo/qp4XfcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VBnhoEa2E5B6rOy3loHOer8zpvLZhPdyNna6XdMZFzo=;
	b=h0RBATyuGeVUn6NJxrWS6XNHhVqLz1gAQxt/6KQtsJoiYwiTSaN9FnEddwu/hNtf7eod
	 M2sQBW28Jo0VtSI2lyvud9P5+Orq7KDNWubwu6RNBvj5lN1fclhpCk0R94bpfo6Ccxlw6
	 i6oV0O0Lck5qIuRmqedPbTudys9w/uxTgqQm3LGyE4J3KWCzXXf6K/MZdHcmFmUKWiRug
	 UMs5V0cCceFYiwN9r/bZ1akNJkNMBhVQntuInWhJw31ld2H/+dzmqHZCHMs50eIMn/jCU
	 p2+oQYvGIzK4ElMQkYZk03NBj1Ly5iGFi6ir8uajAw4ZvDxc+jTtsDaqoWUYoo1BN6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUPdCQIg;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5871B606A31F
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 11:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5871B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GUPdCQIg
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3e537fddso2688505e9.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 03:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717717; x=1799322517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBnhoEa2E5B6rOy3loHOer8zpvLZhPdyNna6XdMZFzo=;
        b=GUPdCQIg7dgJ8UfAZOuQbh6gBOWY5gQi+F2e3yy6HTO6VWuotpXGcWD3rK+288Jqqg
         4IpYQrBPrcUNr1azh0uPmG2hnJlijxGGz4BSsvAzcvmEPwXI7IJVVoUTxI5aeUgOwHp0
         8p5tOOJao9Fz1fs2Y4q6SjJLJQw6pJMT4HJYrK94RoivECS1elCQD2RZe55tF7a8JHbW
         J3QCq8w+s4oiO2zbqJaEpM13ymdDLie32q/jgJQdfdeOBDhbXdSmwG/cpDTRdS1Kc+qF
         93JaMOPqLZOLyH7zafViiqsJGaLMBAR4JYzIVDQBLn3wqY1OuXnFoA4aTHYSp8x04M2N
         VDKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717717; x=1799322517;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBnhoEa2E5B6rOy3loHOer8zpvLZhPdyNna6XdMZFzo=;
        b=Rbfrq32Ckxn/T34El6wHdKze3IDpmJZbes1lMIEFzDphUSz1LrS4BGhOtAqRWIjpHS
         w4BSG+wLhiI/+NqBR6EBvRQixNDhBOgBw3uFYr69Ijd5egPkTtpNH2gid6gmhQGZv0bZ
         lWramhlCKYaDkWMpgL2H7Ik2pxsBdqUqNaS4dV8/yKnZ0OaHa9R2SJAL4HvtSPw9KGPM
         6sAa6SOsm9GdMg+wjjDcvLefKKfn+PbCGKbZ/1MEZ2vjWzLQIt/jrxWJ13MRkNm/LMfX
         PDctWa0jPMLCYWnTarHNu+kyMm8faDGjsGQuvhcrWsGlAUOcLuN4C4Ci3LkFsEkQqil0
         9A2Q==
X-Gm-Message-State: AB4q+uEwZ/40LF0oWxbjB3M2xnHhroRPfKJNhJA5DfN/9t2DzqvhyoxW
	zQV5v4WMuvNnPktiTTu/CodChr3busvrWDfX0PVKQPgHYS+Y8oucHOvnlxTZtGeR
X-Gm-Gg: AZFdTZfH6BAKyF112wm6Gi8ZbnGIKFZtrZX5pA3nctK4UQwpHMnT/QO44HIT1H20kPb
	RUjj1DMz9ieqd0P1SnuzbnRYwa62kh+myhePva9seq+LYhP0UMsNv4qIvL5G/cPLVKKJIPq9jP6
	6KUaXZh6YEH8GyG9nrtYdKZt8eyTKilYPtKFOkhtiLvrbOCUWy6GJ5GlkLdPOKWUO1CBDW0j1MH
	dYurEx8rFHnoK6jU7vvznj6N4jB541ItIIrh4R+LhaDyP23h2MSGexyGeB6JjfxHFJIM0Mftvvo
	JACl/y+48QJZGqVCnFGgWtioBFUQ5yP78BADTI7khrTotgiWTf8AHWxXhyfFlPfTmNy19HZNNzf
	ydXtR7p0xzcBGrIW7QTmiIQpf8IDEpK/O3eVXBG+0Z1PFyerYYsFTCIPoRnDGEbl3uHP6FpaMiW
	Yes59FeAb8ZhCS01VHsTd+bKlQfSKNkioshD8P9esd23tLliHjCuIb3/V2iE/eS6OoST8H7fEXs
	DAEqsCkaY2HV9XajRf3ZEdPHx45YA5n3+xc3qacpm47wZ6j7i4pc359fVr2NzEKKN1od2pVbgTQ
	/E8om/EggGdc4W5bkuPYkbDgrMdwoMOd1ElFic2ajEdlyvVCk/Qa3dyCz/QLqHvSmMd4ya9XOdY
	=
X-Received: by 2002:a05:600d:17:b0:4bd:d20f:7998 with SMTP id 5b1f17b1804b1-4bdd20f7ea5mr368411545e9.1.1798717716416;
        Thu, 31 Dec 2026 03:48:36 -0800 (PST)
Received: from localhost.localdomain ([2001:9e8:b38e:bf00:260d:f00f:b858:8c00])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm753586745e9.1.2026.12.31.03.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:48:36 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [PATCH BlueZ] iso-tester: Add a power off with a BIG
Date: Thu, 31 Dec 2026 12:48:22 +0100
Message-ID: <20261231114822.1928884-1-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Power off has to terminate the BIG and to disable its periodic
advertising before the advertising sets are cleared: a controller
refuses LE Clear Advertising Sets while periodic advertising is enabled
(Core, Vol 4, Part E, 7.8.60).

This needs the kernel patch "Bluetooth: hci_sync: Terminate BIGs at
power off": without it the BIG is not terminated.

Assisted-by: Claude:claude-fable-5-2
---
The kernel patch:
https://lore.kernel.org/linux-bluetooth/20261231101345.1921816-1-rolandschober1968@gmail.com/

Without it the case fails with "BIG not terminated".

 tools/iso-tester.c | 118 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 118 insertions(+)

diff --git a/tools/iso-tester.c b/tools/iso-tester.c
index c51f43b09..63c5bc308 100644
--- a/tools/iso-tester.c
+++ b/tools/iso-tester.c
@@ -700,6 +700,9 @@ struct iso_client_data {
 	bool big;
 	bool terminate;
 
+	/* Power off the controller while the BIG is there */
+	bool power_off;
+
 	/* Enable BT_PKT_SEQNUM for RX packet sequence numbers */
 	bool pkt_seqnum;
 
@@ -2144,6 +2147,17 @@ static const struct iso_client_data bcast_1_1_16_2_1_send = {
 	.base_len = sizeof(base_lc3_16_2_1),
 };
 
+/* Power off ends the BIG and its periodic advertising before the sets */
+static const struct iso_client_data bcast_1_1_16_2_1_power_off = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.power_off = true,
+};
+
 static const struct iso_client_data bcast_16_2_1_send_sid = {
 	.qos = QOS_OUT_16_2_1,
 	.expect_err = 0,
@@ -3825,6 +3839,94 @@ static void iso_send_data(struct test_data *data, struct tester_io *io)
 	data->step++;
 }
 
+static bool big_terminated;
+static bool pa_disabled;
+static bool sets_before_pa;
+
+static bool hook_term_big(const void *msg, uint16_t len, void *user_data)
+{
+	big_terminated = true;
+
+	return true;
+}
+
+/* The periodic advertising of a BIG is disabled after the BIG is terminated */
+static bool hook_pa_disable(const void *msg, uint16_t len, void *user_data)
+{
+	const struct bt_hci_cmd_le_set_pa_enable *cmd = msg;
+
+	if (len == sizeof(*cmd) && !cmd->enable && big_terminated)
+		pa_disabled = true;
+
+	return true;
+}
+
+/* LE Clear Advertising Sets is refused while periodic advertising is enabled
+ * (Core, Vol 4, Part E, 7.8.60)
+ */
+static bool hook_clear_adv_sets(const void *msg, uint16_t len,
+							void *user_data)
+{
+	if (!pa_disabled)
+		sets_before_pa = true;
+
+	return true;
+}
+
+static void power_off_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_print("Set Powered off: %s (0x%02x)", mgmt_errstr(status),
+								status);
+
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_test_failed();
+		return;
+	}
+
+	if (!big_terminated) {
+		tester_warn("BIG not terminated");
+		tester_test_failed();
+		return;
+	}
+
+	if (!pa_disabled) {
+		tester_warn("Periodic advertising not disabled after the BIG");
+		tester_test_failed();
+		return;
+	}
+
+	if (sets_before_pa) {
+		tester_warn("Sets cleared with periodic advertising enabled");
+		tester_test_failed();
+		return;
+	}
+
+	tester_test_passed();
+}
+
+static void power_off(struct test_data *data)
+{
+	unsigned char param[] = { 0x00 };
+
+	big_terminated = false;
+	pa_disabled = false;
+	sets_before_pa = false;
+
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_TERM_BIG, hook_term_big, NULL);
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_SET_PA_ENABLE, hook_pa_disable,
+				NULL);
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_CLEAR_ADV_SETS,
+				hook_clear_adv_sets, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+				sizeof(param), param, power_off_callback,
+				NULL, NULL);
+}
+
 static bool iso_pollout(struct tester_io *io, uint32_t cond,
 				void *user_data)
 {
@@ -3855,6 +3957,18 @@ static bool iso_pollout(struct tester_io *io, uint32_t cond,
 	if (isodata->bcast) {
 		if (isodata->past)
 			return false;
+
+		if (isodata->power_off) {
+			/* Keep the socket, and with it the BIG */
+			if (!data->io_queue)
+				data->io_queue = queue_new();
+
+			queue_push_tail(data->io_queue, tester_io_ref(io));
+
+			power_off(data);
+			return false;
+		}
+
 		tester_test_passed();
 		return false;
 	}
@@ -5752,6 +5866,10 @@ int main(int argc, char *argv[])
 							&bcast_1_1_16_2_1_send,
 							setup_powered,
 							test_bcast);
+	test_iso("ISO Broadcaster Power Off - Success",
+						&bcast_1_1_16_2_1_power_off,
+						setup_powered,
+						test_bcast);
 	test_iso("ISO Broadcaster SID auto - Success", &bcast_16_2_1_send_sid,
 							setup_powered,
 							test_bcast);

base-commit: 51e6460b50d2d9f83311f35575a42f7e13787cfd
-- 
2.47.3

