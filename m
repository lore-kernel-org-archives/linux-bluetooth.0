Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807113;
	b=TI8Whzg7ptBaLgZC2swMKheSGaHftmNAjoWAK/XQszqWY2uk3nBhPi+hp4HOxYKePHRd
	 /gvDgZaFVAuVaF5haH/UQQZnBDVCVKNCeRpOJJKcL6K4mUvUsHiBySejjSieyiaZVNBM1
	 +Taj2uOvUb7A7SVXR7jUUOtGDVx5JQNT4FuKLfi2asp+hbYZuEEoSM2/CoW9pq8kJsOCg
	 hZ785O7qIhG/N4O4ydSHQvfI3N3pLd5Oxyv8uEUc5unYOgA1LzYFCE2wxkryLZmanTddn
	 26Ro+Ab/sF+zIHWYh4+RA46CjNrYJyNIcAwPPOZtCQ17ZoZFDh0gGvYrCEzVrGwfLpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S/B7AQ7l2LA/zcBdJ5NKWWGqwWoSp5shvWn0AQtXB7A=;
	b=fEYYS8VwCAVL6+9Lod4kNjZLTDr3zeOnOFc3qIDsuc2wsmILtFN4krfn3O2eOvMfMv+D
	 DY5AABusRYek5Cfk4Sn1tBT1IIvZgwUV3rBK5cfIP9HPvOLkggWPs2EgQRt/UT40HYZYc
	 pz+Q7SgNJvKK+NInNzK/khta9OgfWMM7MSMzfOoaf3h6Z9um+xd2Eg1MhJsuEvuZjDaDE
	 r3nEKJJMiQgNJSEuJgoPYJ07NzpFE/mCKjD9FQXpjktRdQGhQ/HpFg64QkYf+AbUDQ7MC
	 Hx0pJQ6qXEGfnOKzrDspotn3ADebQKwk6utZHixSEdMGx5ccE8wvl1aNQevIPZ4+Jiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTqe1SDg;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B529606A334
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 09:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B529606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TTqe1SDg
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a41f145599so25094f8f.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807110; x=1797411910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/B7AQ7l2LA/zcBdJ5NKWWGqwWoSp5shvWn0AQtXB7A=;
        b=TTqe1SDgHRIxz8D5yarTsQ8l6OmVoBOsC0vNiBsFeZwtKAEld/H9pR2UV5E4HU5T6h
         AGx8CQ93g/iwGssJoKZ5zh/eVuHlkrxCInQnXadxzCusAlNtImHRUKAUyW4O72S5VqDo
         rYeeUAZjgE+uZDJd/VmivbSbRXOLlMNXJ7SguWgBeMsYvIY/itKrbnf0cIrn+0TrHeny
         V8Hi897YVkXPnFKjwz15pLLM6pgI3ktcMnxvJCSVSqQmCHxW0X/oPARyIpPyX+Hjzfcg
         +xHiW28ErPClCmRxhLzBNJ8e82IqZC/3bA6epSEKBx0UPkB3hRSgil/lVOa95hlE3wO4
         rFTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807110; x=1797411910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/B7AQ7l2LA/zcBdJ5NKWWGqwWoSp5shvWn0AQtXB7A=;
        b=z7k/YI/MWb0l6rp188dr/h6ova5B4+U7RzTPSGi4DzqpgQ8O4u/cIw7oQxA7cZjEEp
         BQChtwWv1fCLX66yqSihB72kDpFKPtTOtT6znQLoTVe51edxN9nxF1xdkJEZY0ff++nz
         zE7V2P1hXloBgdR9GEw3dryHk7WZtfTenCgiVnOfaPz0JupRnii5x4QJoXiMCbEM5esb
         C6DAuqDPwP8nJdRyuI85+n4qcQo5E75yxdAmpTyJk/hBdw3y8vW3f65lj0BAAZCmui6O
         q96mmJJyy4CwF0rZ6FkEfm1KkUR5ZWjbHHNniI4pBbzas/z8Kk9jInnT7FZxoYzEKAl3
         WWrw==
X-Gm-Message-State: AB4q+uE6PDXRSZ4xR9n78UcL0GvEVxCl/1NxWhnchRUXz8i7pGGIVZue
	o7/nK8EXKxagP2o7qfdNCQjGhKvVHVYyqDfLx+SLRBzOSlHOAE2HENHFPz0KN7oeWzg=
X-Gm-Gg: AZFdTZcdXnwFgiYRSHYuzlTSPWXBHxNXZiW802VK5/h5i/GwxLNV8k5vU9kRJZlnUBJ
	OyDjJjK734mLM+JKoSEO6Iyj89PZnW3U0a7emKoqZ6pSDi+0qg09Gde3/MlsiYtrmnidqufvWja
	kwSl3gPhWf9dbSQHb0NZ5ShAiI7XMIoRM5AZ8MpcDCRX5LeDclMsWeGX73OlUXNM5YqtpMYjmn1
	A/l9/MashXfBs2b5dNUz2k5IGEupzWm4AoGp3rRUzDdXqMf6kMKa/0/J2PycYJ0qaWYEjUhKwtf
	nst9mTNzAoN3TZ23IDvp+Q7r7U7RBHL6on6C4sm/AtVqYk7TK2GEGXL6pMcLYrS4D/hfjHGg+4S
	EzxDMYzRDHFNU+rD3q+0ulxn4ZV7kmQ5tDTliEjyFGVuNf4r8IGgsvzaguTjH+15T0qzgzebONC
	eNBPUOJBRlXb/EKGpabwSayy333cnBi27QiCClh4aKtJ/ZaBWqYVGVZd6byJTrXFfr7GSVlgA1R
	J0etenF6dFJ01RvDGHRuXPJlLPQLt+TsGkHf2nHGQdjuX3ExoF198S74scL0jqprHy7xVIaJ7kC
	5Ff/P0SQ+f7eSLvxPGZrirgAi3ThwhDxblPRaHJU143+rbcFUADBXVXw
X-Received: by 2002:a5d:5c04:0:b0:490:540:f95f with SMTP id ffacd0b85a97d-4e0f8eba6bdmr1233225f8f.5.1796807108815;
        Wed, 09 Dec 2026 01:05:08 -0800 (PST)
Received: from schinder.corp.hoffmann-group.com ([2003:8:2:4::5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm4719519f8f.28.2026.12.09.01.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:05:08 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v6 13/14] mgmt-tester: Add periodic advertising and PAwR tests
Date: Wed,  9 Dec 2026 10:04:48 +0100
Message-ID: <20261209090449.175073-14-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209090449.175073-1-rolandschober1968@gmail.com>
References: <20261209090449.175073-1-rolandschober1968@gmail.com>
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

Add tests for Add Periodic Advertising Parameters, Add Periodic
Advertising Data, Set Periodic Advertising Subevent Data and the
Periodic Advertising Subevent Data Request event:

 - the HCI commands sent for plain periodic advertising and for
   Periodic Advertising with Responses, on a second instance as well,
   which gets an advertising SID of its own;
 - Add Extended Advertising Data, which enables the advertising set
   and then its train, also after one which was refused;
 - parameters and states which are refused, an instance with a
   timeout among them, Add Extended Advertising Parameters for a
   periodic instance, and controllers without the features;
 - an instance which waits for its data: it is not advertised by Set
   Advertising off or on resume, a command for another instance does
   not end its wait, and commands queued behind its parameters do not
   replace it;
 - Remove Advertising, Set Powered off and Set Low Energy off with a
   train running, where periodic advertising has to be disabled before
   the advertising set is removed, and the first two after a command
   for the instance was refused;
 - Set Advertising on a controller with one advertising set, which is
   Busy while a periodic instance uses the set;
 - suspend with a train, and a train set up while suspended: the two
   events are masked, and the data requests come again after resume;
 - subevent data sent before the controller asked for it, in answer to
   its request, in two commands at once and twice for one subevent;
 - subevent data the kernel refuses: a subevent or a response slot the
   train does not have, a subevent named twice and more entries than
   the HCI command takes.

Assisted-by: Claude:claude-fable-5-2
---
 tools/mgmt-tester.c | 2555 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 2555 insertions(+)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index acf40b8a2..044426b71 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -37,6 +37,7 @@
 #include "emulator/btdev.h"
 
 #include "src/shared/util.h"
+#include "src/shared/io.h"
 #include "src/shared/tester.h"
 #include "src/shared/mgmt.h"
 #include "src/shared/queue.h"
@@ -8228,6 +8229,1713 @@ static void setup_command_generic(const void *test_data)
 	}
 }
 
+/* Periodic advertising and Periodic Advertising with Responses over MGMT */
+static const uint8_t pa_ext_adv_params[] = {
+	0x01, /* instance */
+	0x80, 0x00, 0x00, 0x00, /* flags: secondary channel LE 1M */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_params_2[] = {
+	0x02, /* instance */
+	0x80, 0x00, 0x00, 0x00, /* flags: secondary channel LE 1M */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_params_conn[] = {
+	0x01, /* instance */
+	0x81, 0x00, 0x00, 0x00, /* flags: connectable, LE 1M */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_params_legacy[] = {
+	0x01, /* instance */
+	0x00, 0x00, 0x00, 0x00, /* flags: none, legacy PDUs */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_data[] = {
+	0x01, /* instance */
+	0x04, /* Ad data len */
+	0x00, /* Scan response data len */
+	0x03, /* Section length */
+	0x19, /* GAP Appearance */
+	0x01,
+	0x23,
+};
+
+static const uint8_t pa_ext_adv_data_2[] = {
+	0x02, /* instance */
+	0x04, /* Ad data len */
+	0x00, /* Scan response data len */
+	0x03, /* Section length */
+	0x19, /* GAP Appearance */
+	0x01,
+	0x23,
+};
+
+static const uint8_t pa_instance_1[] = { 0x01 };
+static const uint8_t pa_instance_2[] = { 0x02 };
+static const uint8_t pa_instance_all[] = { 0x00 };
+
+static const uint8_t pa_params[] = {
+	0x01, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, /* num_subevents */
+	0x00, /* subevent_interval */
+	0x00, /* response_slot_delay */
+	0x00, /* response_slot_spacing */
+	0x00, /* num_response_slots */
+};
+
+static const uint8_t pa_params_2[] = {
+	0x02, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+};
+
+static const uint8_t pa_params_short[] = {
+	0x01, /* instance */
+	0x05, 0x00, /* min_interval: below 7.5 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+};
+
+static const uint8_t pa_params_min_max[] = {
+	0x01, /* instance */
+	0x51, 0x00, /* min_interval: above the maximum */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+};
+
+/* An interval which leaves time to answer a data request, also on a slow
+ * machine: the controller asks again with every interval.
+ */
+static const uint8_t pawr_params[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+/* The first data request comes after one interval: time to send data which
+ * was not asked for
+ */
+static const uint8_t pawr_params_slow[] = {
+	0x01, /* instance */
+	0x40, 0x06, /* min_interval: 2 s */
+	0x40, 0x06, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+/* The interval has room for the subevents: only their number is wrong */
+static const uint8_t pawr_params_subevents[] = {
+	0x01, /* instance */
+	0x00, 0x04, /* min_interval: 1.28 s */
+	0x00, 0x04, /* max_interval */
+	0x81, /* num_subevents: more than 128 */
+	0x06, 0x02, 0x08, 0x05,
+};
+
+/* The command may be longer: fields can be added to it later */
+static const uint8_t pa_params_long[] = {
+	0x01, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, /* not known to the kernel */
+};
+
+static const uint8_t pa_params_pawr_values[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x00, /* num_subevents: none */
+	0x06, /* subevent_interval */
+	0x00, 0x00, 0x00,
+};
+
+static const uint8_t pawr_params_subevent_interval[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x05, /* subevent_interval: below 7.5 ms */
+	0x02, 0x08, 0x05,
+};
+
+static const uint8_t pawr_params_subevents_interval[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x41, /* subevent_interval: five of them take 406.25 ms */
+	0x02, 0x08, 0x05,
+};
+
+static const uint8_t pawr_params_slot_delay[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x00, /* response_slot_delay: none */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+static const uint8_t pawr_params_slots[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x09, /* response_slot_spacing: five slots take 5.625 ms */
+	0x05, /* num_response_slots */
+};
+
+/* More subevents than one Set PA Subevent Data command can have entries */
+static const uint8_t pawr_params_16[] = {
+	0x01, /* instance */
+	0x40, 0x06, /* min_interval: 2 s */
+	0x40, 0x06, /* max_interval */
+	0x10, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+static const uint8_t pa_ext_adv_params_scan[] = {
+	0x01, /* instance */
+	0x80, 0x00, 0x01, 0x00, /* flags: LE 1M, scannable */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_data_scan_rsp[] = {
+	0x01, /* instance */
+	0x04, /* Ad data len */
+	0x04, /* Scan response data len */
+	0x03, 0x19, 0x01, 0x23, /* GAP Appearance */
+	0x03, 0x19, 0x01, 0x23,
+};
+
+static const uint8_t pa_add_advertising[] = {
+	0x01, /* instance */
+	0x00, 0x00, 0x00, 0x00, /* flags */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, /* adv data len */
+	0x00, /* scan rsp len */
+};
+
+static const uint8_t hci_pa_params[] = {
+	0x01, /* handle */
+	0x50, 0x00, /* min_interval */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, /* properties */
+};
+
+static const uint8_t hci_pa_params_2[] = {
+	0x02, /* handle */
+	0x50, 0x00, /* min_interval */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, /* properties */
+};
+
+static const uint8_t hci_pa_params_v2[] = {
+	0x01, /* handle */
+	0x40, 0x01, /* min_interval */
+	0x40, 0x01, /* max_interval */
+	0x00, 0x00, /* properties */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval */
+	0x02, /* response_slot_delay */
+	0x08, /* response_slot_spacing */
+	0x05, /* num_response_slots */
+};
+
+static const uint8_t hci_pa_enable[] = { 0x01, 0x01 };
+static const uint8_t hci_pa_disable[] = { 0x00, 0x01 };
+static const uint8_t hci_pa_remove_set[] = { 0x01 };
+
+static const uint8_t pa_data[] = {
+	0x01, /* instance */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00, /* Manufacturer data */
+};
+
+static const uint8_t pa_data_len[] = {
+	0x01, /* instance */
+	0x05, /* data_len: one more than there is */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t hci_pa_data[] = {
+	0x01, /* handle */
+	0x03, /* operation: complete */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_0[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_1[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x01, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x01,
+};
+
+static const uint8_t pa_subevent_data_5[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x05, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x05,
+};
+
+static const uint8_t pa_subevent_data_slots[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, /* subevent */
+	0x01, /* response_slot_start */
+	0x05, /* response_slot_count: one beyond the last slot */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_same[] = {
+	0x01, /* instance */
+	0x02, /* num_subevents */
+	0x00, 0x00, 0x05, /* subevent 0 */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+	0x00, 0x00, 0x05, /* subevent 0 again */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x01,
+};
+
+/* One entry more than the HCI command can have. Without data, as the
+ * command has no room for 16 entries with data either.
+ */
+static const uint8_t pa_subevent_data_16[] = {
+	0x01, /* instance */
+	0x10, /* num_subevents */
+	0x00, 0x00, 0x05, 0x00,
+	0x01, 0x00, 0x05, 0x00,
+	0x02, 0x00, 0x05, 0x00,
+	0x03, 0x00, 0x05, 0x00,
+	0x04, 0x00, 0x05, 0x00,
+	0x05, 0x00, 0x05, 0x00,
+	0x06, 0x00, 0x05, 0x00,
+	0x07, 0x00, 0x05, 0x00,
+	0x08, 0x00, 0x05, 0x00,
+	0x09, 0x00, 0x05, 0x00,
+	0x0a, 0x00, 0x05, 0x00,
+	0x0b, 0x00, 0x05, 0x00,
+	0x0c, 0x00, 0x05, 0x00,
+	0x0d, 0x00, 0x05, 0x00,
+	0x0e, 0x00, 0x05, 0x00,
+	0x0f, 0x00, 0x05, 0x00,
+};
+
+static const uint8_t hci_pa_subevent_data_0[] = {
+	0x01, /* handle */
+	0x01, /* num_subevents */
+	0x00, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_none[] = {
+	0x01, /* instance */
+	0x00, /* num_subevents */
+};
+
+static const uint8_t pa_subevent_data_short[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, 0x00, 0x05,
+	0x05, /* data_len: one more than there is */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_long[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, 0x00, 0x05,
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+	0x00, /* an octet after the last entry */
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance_conn[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_conn,
+		.send_len = sizeof(pa_ext_adv_params_conn),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance_legacy[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_legacy,
+		.send_len = sizeof(pa_ext_adv_params_legacy),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instances[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_2,
+		.send_len = sizeof(pa_ext_adv_params_2),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_periodic[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params,
+		.send_len = sizeof(pa_params),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_train[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params,
+		.send_len = sizeof(pa_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+/* Instance 1 advertises, instance 2 has the periodic advertising train */
+static const struct setup_mgmt_cmd pa_setup_trains[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_2,
+		.send_len = sizeof(pa_ext_adv_params_2),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params_2,
+		.send_len = sizeof(pa_params_2),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data_2,
+		.send_len = sizeof(pa_ext_adv_data_2),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_periodic[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params,
+		.send_len = sizeof(pawr_params),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_train[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params,
+		.send_len = sizeof(pawr_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_train_slow[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params_slow,
+		.send_len = sizeof(pawr_params_slow),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_train_16[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params_16,
+		.send_len = sizeof(pawr_params_16),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+/* Instance 1 advertises and has no train */
+static const struct setup_mgmt_cmd pa_setup_advertising[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance_scan[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_scan,
+		.send_len = sizeof(pa_ext_adv_params_scan),
+	},
+};
+
+/* The extended advertising parameters are set again for a periodic instance.
+ * The second instance gets an advertising SID of its own.
+ */
+static const uint8_t hci_pa_ext_adv_params[] = {
+	0x01, /* handle */
+	0x00, 0x00, /* properties: not connectable, not scannable */
+	0x00, 0x08, 0x00, /* min_interval */
+	0x00, 0x08, 0x00, /* max_interval */
+	0x07, /* channel_map */
+	0x00, /* own_addr_type */
+	0x00, /* peer_addr_type */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* peer_addr */
+	0x00, /* filter_policy */
+	0x00, /* tx_power: what the controller selected before */
+	0x01, /* primary_phy */
+	0x00, /* secondary_max_skip */
+	0x01, /* secondary_phy */
+	0x00, /* sid */
+	0x00, /* notif_enable */
+};
+
+static const uint8_t hci_pa_ext_adv_params_2[] = {
+	0x02, /* handle */
+	0x00, 0x00, /* properties: not connectable, not scannable */
+	0x00, 0x08, 0x00, /* min_interval */
+	0x00, 0x08, 0x00, /* max_interval */
+	0x07, /* channel_map */
+	0x00, /* own_addr_type */
+	0x00, /* peer_addr_type */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* peer_addr */
+	0x00, /* filter_policy */
+	0x00, /* tx_power: what the controller selected before */
+	0x01, /* primary_phy */
+	0x00, /* secondary_max_skip */
+	0x01, /* secondary_phy */
+	0x01, /* sid: instance 1 has 0 */
+	0x00, /* notif_enable */
+};
+
+/* The train is not enabled yet: Add Extended Advertising Data does that */
+static const struct hci_cmd_data pa_params_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+		.len = sizeof(hci_pa_ext_adv_params),
+		.param = hci_pa_ext_adv_params,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_PARAMS,
+		.len = sizeof(hci_pa_params),
+		.param = hci_pa_params,
+	},
+	{},
+};
+
+static const struct hci_cmd_data pa_params_2_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+		.len = sizeof(hci_pa_ext_adv_params_2),
+		.param = hci_pa_ext_adv_params_2,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_PARAMS,
+		.len = sizeof(hci_pa_params_2),
+		.param = hci_pa_params_2,
+	},
+	{},
+};
+
+static const struct hci_cmd_data pawr_params_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+		.len = sizeof(hci_pa_ext_adv_params),
+		.param = hci_pa_ext_adv_params,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_PARAMS_V2,
+		.len = sizeof(hci_pa_params_v2),
+		.param = hci_pa_params_v2,
+	},
+	{},
+};
+
+static const uint8_t hci_pa_ext_adv_enable[] = {
+	0x01, /* enable */
+	0x01, /* num_of_sets */
+	0x01, /* handle */
+	0x00, 0x00, /* duration */
+	0x00, /* max_events */
+};
+
+/* Add Extended Advertising Data enables the set and its train */
+static const struct hci_cmd_data pa_start_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+		.len = sizeof(hci_pa_ext_adv_enable),
+		.param = hci_pa_ext_adv_enable,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_enable),
+		.param = hci_pa_enable,
+	},
+	{},
+};
+
+/* Both commands have to be sent. Their order is not checked here: the
+ * emulator refuses to remove a set with periodic advertising enabled, which
+ * fails the command.
+ */
+static const struct hci_cmd_data pa_remove_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_disable),
+		.param = hci_pa_disable,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_REMOVE_ADV_SET,
+		.len = sizeof(hci_pa_remove_set),
+		.param = hci_pa_remove_set,
+	},
+	{},
+};
+
+static const uint8_t hci_pa_disable_0[] = { 0x00, 0x00 };
+static const uint8_t hci_pa_remove_set_0[] = { 0x00 };
+
+/* The same for instance 1 of a controller with a single advertising set */
+static const struct hci_cmd_data pa_remove_1_set_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_disable_0),
+		.param = hci_pa_disable_0,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_REMOVE_ADV_SET,
+		.len = sizeof(hci_pa_remove_set_0),
+		.param = hci_pa_remove_set_0,
+	},
+	{},
+};
+
+static const uint8_t hci_pa_disable_2[] = { 0x00, 0x02 };
+
+static const struct hci_cmd_data pa_remove_all_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_disable_2),
+		.param = hci_pa_disable_2,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_CLEAR_ADV_SETS,
+		.len = 0,
+	},
+	{},
+};
+
+static const struct generic_data pa_params_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_params_hci_cmds,
+};
+
+static const struct generic_data pa_params_success_2 = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instances,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instances),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_2,
+	.send_len = sizeof(pa_params_2),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_2,
+	.expect_len = sizeof(pa_instance_2),
+	.expect_hci_list = pa_params_2_hci_cmds,
+};
+
+static const struct generic_data pa_params_not_powered = {
+	.setup_settings = settings_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_REJECTED,
+};
+
+static const struct generic_data pa_params_no_instance = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_connectable = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance_conn,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance_conn),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_legacy = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance_legacy,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance_legacy),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_short_interval = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_short,
+	.send_len = sizeof(pa_params_short),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_min_above_max = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_min_max,
+	.send_len = sizeof(pa_params_min_max),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* For a controller without the feature, with or without an instance */
+static const struct generic_data pa_params_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pawr_params_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pawr_params_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pawr_params_hci_cmds,
+};
+
+static const struct generic_data pawr_params_too_many_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_subevents,
+	.send_len = sizeof(pawr_params_subevents),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_long_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_long,
+	.send_len = sizeof(pa_params_long),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_params_hci_cmds,
+};
+
+/* The parameters can be changed until the instance is advertised: here a
+ * train without subevents becomes one with subevents.
+ */
+static const struct generic_data pa_params_again = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pawr_params_hci_cmds,
+};
+
+static const struct generic_data pa_params_scannable = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance_scan,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance_scan),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_advertising = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_advertising,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_advertising),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_params_train_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_params_pawr_values_no_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_pawr_values,
+	.send_len = sizeof(pa_params_pawr_values),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_short_subevent_interval = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_subevent_interval,
+	.send_len = sizeof(pawr_params_subevent_interval),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_subevents_beyond_interval = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_subevents_interval,
+	.send_len = sizeof(pawr_params_subevents_interval),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_no_slot_delay = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_slot_delay,
+	.send_len = sizeof(pawr_params_slot_delay),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_slots_beyond_subevent = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_slots,
+	.send_len = sizeof(pawr_params_slots),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* Add Extended Advertising Data starts the advertising and then the train */
+static const struct generic_data pa_start_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data,
+	.send_len = sizeof(pa_ext_adv_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_start_hci_cmds,
+};
+
+/* The instance is still periodic and waits for its data: the train starts */
+static const struct generic_data pa_queued_behind_params = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data,
+	.send_len = sizeof(pa_ext_adv_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_start_hci_cmds,
+};
+
+/* A suspended host is not asked for subevent data either if the train was
+ * set up while it was suspended.
+ */
+static const struct generic_data pawr_suspended_setup = {
+	.setup_settings = settings_powered_le,
+};
+
+/* A periodic instance is not scannable */
+static const struct generic_data pa_start_scan_rsp = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data_scan_rsp,
+	.send_len = sizeof(pa_ext_adv_data_scan_rsp),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* A periodic instance cannot be set up again: it has to be removed first */
+static const struct generic_data pa_ext_adv_params_periodic = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+	.send_param = pa_ext_adv_params,
+	.send_len = sizeof(pa_ext_adv_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_ext_adv_params_train_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+	.send_param = pa_ext_adv_params,
+	.send_len = sizeof(pa_ext_adv_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_add_advertising_train_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_ADVERTISING,
+	.send_param = pa_add_advertising,
+	.send_len = sizeof(pa_add_advertising),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+/* For a controller without the feature, with or without an instance */
+static const struct generic_data pa_data_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pa_data_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_DATA,
+	.expect_hci_param = hci_pa_data,
+	.expect_hci_len = sizeof(hci_pa_data),
+};
+
+/* The data can be changed while the train runs */
+static const struct generic_data pa_data_success_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_DATA,
+	.expect_hci_param = hci_pa_data,
+	.expect_hci_len = sizeof(hci_pa_data),
+};
+
+static const struct generic_data pa_data_not_periodic = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_data_invalid_len = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data_len,
+	.send_len = sizeof(pa_data_len),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const uint8_t pa_data_structure[] = {
+	0x01, /* instance */
+	0x04, /* data_len */
+	0x04, 0xff, 0x59, 0x00, /* one octet more than there is */
+};
+
+static const struct generic_data pa_data_invalid_structure = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data_structure,
+	.send_len = sizeof(pa_data_structure),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_data_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_remove_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+/* Global advertising cannot take the set of a periodic instance: the
+ * controller refuses legacy advertising on a set with a train.
+ */
+static const struct generic_data pawr_1_set_adv_on = {
+	.setup_adv_sets = 1,
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_ADVERTISING,
+	.send_param = set_adv_on_param,
+	.send_len = sizeof(set_adv_on_param),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+/* The same before the train is started */
+static const struct generic_data pawr_1_set_pending_adv_on = {
+	.setup_adv_sets = 1,
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_periodic),
+	.send_opcode = MGMT_OP_SET_ADVERTISING,
+	.send_param = set_adv_on_param,
+	.send_len = sizeof(set_adv_on_param),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+/* The instance and its train are still there: both can be removed */
+static const struct generic_data pa_1_set_queued_adv_on = {
+	.setup_adv_sets = 1,
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_1_set_hci_cmds,
+};
+
+static const struct generic_data pawr_remove_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+/* An instance with a timeout cannot have a train: when the timeout ends the
+ * controller stops only the advertising of the set.
+ */
+static const uint8_t pa_ext_adv_params_timeout[] = {
+	0x01, /* instance */
+	0x80, 0x20, 0x00, 0x00, /* flags: secondary channel LE 1M, timeout */
+	0x00, 0x00, /* duration */
+	0x01, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance_timeout[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_timeout,
+		.send_len = sizeof(pa_ext_adv_params_timeout),
+	},
+};
+
+static const struct generic_data pa_params_timeout = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance_timeout),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* What follows the known parameters has to be 0 */
+static const uint8_t pa_params_long_set[] = {
+	0x01, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x01, /* not known to the kernel */
+};
+
+static const struct generic_data pa_params_long_set_invalid = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_long_set,
+	.send_len = sizeof(pa_params_long_set),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* A periodic instance which waits for its data is not advertised when Set
+ * Advertising is switched off.
+ */
+static const struct generic_data pa_pending_adv_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_SET_ADVERTISING,
+	.send_param = set_adv_off_param,
+	.send_len = sizeof(set_adv_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_settings_unset = MGMT_SETTING_ADVERTISING,
+};
+
+/* Instance 1 advertises, instance 2 is periodic and waits for its data */
+static const struct setup_mgmt_cmd pa_setup_adv_and_pending[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_2,
+		.send_len = sizeof(pa_ext_adv_params_2),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params_2,
+		.send_len = sizeof(pa_params_2),
+	},
+};
+
+static const struct generic_data pa_pending_resume = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_adv_and_pending,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_adv_and_pending),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_2,
+	.send_len = sizeof(pa_instance_2),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_2,
+	.expect_len = sizeof(pa_instance_2),
+};
+
+/* The instance and its train are still there: both can be removed */
+static const struct generic_data pa_queued_params = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+static const struct generic_data pa_remove_all_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_trains,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_trains),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_all,
+	.send_len = sizeof(pa_instance_all),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_all,
+	.expect_len = sizeof(pa_instance_all),
+	.expect_hci_list = pa_remove_all_hci_cmds,
+};
+
+/* The emulator refuses LE Clear Advertising Sets while periodic advertising
+ * is enabled, which fails Set Powered. The instance goes with the advertising
+ * sets, as any instance does.
+ */
+static const struct generic_data pawr_power_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_POWERED,
+	.send_param = set_powered_off_param,
+	.send_len = sizeof(set_powered_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+};
+
+/* Add Extended Advertising Data was refused before, and the periodic instance
+ * has no train yet: nothing of it may stand in the way of LE Clear
+ * Advertising Sets.
+ */
+static const struct generic_data pa_refused_power_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_SET_POWERED,
+	.send_param = set_powered_off_param,
+	.send_len = sizeof(set_powered_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+};
+
+/* A periodic instance is kept when Add Extended Advertising Data is refused,
+ * and can be started with the next one.
+ */
+static const struct generic_data pa_refused_start = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data,
+	.send_len = sizeof(pa_ext_adv_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_start_hci_cmds,
+};
+
+static const char pa_settings_le_off[] = { 0x81, 0x00, 0x00, 0x00 };
+
+/* Set Low Energy off forgets the instances: the train has to be disabled
+ * before that, or no later power off can clear the advertising sets.
+ */
+static const struct generic_data pa_le_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_SET_LE,
+	.send_param = set_le_off_param,
+	.send_len = sizeof(set_le_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_settings_le_off,
+	.expect_len = sizeof(pa_settings_le_off),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_ENABLE,
+	.expect_hci_param = hci_pa_disable,
+	.expect_hci_len = sizeof(hci_pa_disable),
+};
+
+/* An instance with a running train is kept when the command is refused */
+static const struct generic_data pa_refused_remove = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+static const struct generic_data pa_subevent_data_no_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pa_subevent_data_not_powered = {
+	.setup_settings = settings_le,
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_REJECTED,
+};
+
+static const struct generic_data pa_subevent_data_no_entries = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_none,
+	.send_len = sizeof(pa_subevent_data_none),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_short_entry = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_short,
+	.send_len = sizeof(pa_subevent_data_short),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_trailing = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_long,
+	.send_len = sizeof(pa_subevent_data_long),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The train has subevents 0 to 4 */
+static const struct generic_data pa_subevent_data_no_such_subevent = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_5,
+	.send_len = sizeof(pa_subevent_data_5),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The train has response slots 0 to 4 */
+static const struct generic_data pa_subevent_data_no_such_slot = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_slots,
+	.send_len = sizeof(pa_subevent_data_slots),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_subevent_twice = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_same,
+	.send_len = sizeof(pa_subevent_data_same),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The train has 16 subevents, the HCI command takes 15 entries */
+static const struct generic_data pa_subevent_data_too_many = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_16,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_16),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_16,
+	.send_len = sizeof(pa_subevent_data_16),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The controller refuses data it has not asked for yet */
+static const struct generic_data pa_subevent_data_no_request = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_slow,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_slow),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_BUSY,
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA,
+	.expect_hci_param = hci_pa_subevent_data_0,
+	.expect_hci_len = sizeof(hci_pa_subevent_data_0),
+};
+
+/* What a test sends when the controller asks for subevent data, and the
+ * status it expects for each command.
+ */
+struct pawr_answer {
+	const void *param;
+	uint16_t len;
+	uint8_t status;
+};
+
+static const uint8_t pawr_data_request_all[] = {
+	0x01, /* instance */
+	0x00, /* subevent_start */
+	0x05, /* subevent_data_count */
+};
+
+static const struct pawr_answer pawr_answers_one[] = {
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+/* Both commands are out before the controller answers the first */
+static const struct pawr_answer pawr_answers_two[] = {
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ pa_subevent_data_1, sizeof(pa_subevent_data_1),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+/* The controller takes the data of a subevent once */
+static const struct pawr_answer pawr_answers_twice[] = {
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_BUSY },
+	{ pa_subevent_data_1, sizeof(pa_subevent_data_1),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+/* The train has subevents 0 to 4. The kernel refuses the first command
+ * and the second one still gets through.
+ */
+static const struct pawr_answer pawr_answers_refused[] = {
+	{ pa_subevent_data_5, sizeof(pa_subevent_data_5),
+						MGMT_STATUS_INVALID_PARAMS },
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+static const struct generic_data pawr_data_request = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+};
+
+static const struct generic_data pawr_answer_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA,
+	.expect_hci_param = hci_pa_subevent_data_0,
+	.expect_hci_len = sizeof(hci_pa_subevent_data_0),
+	.send_param = pawr_answers_one,
+};
+
+static const struct generic_data pawr_answer_two = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_param = pawr_answers_two,
+};
+
+/* The second answer has to be out before the controller asks again: the
+ * slow train leaves 2 s for it
+ */
+static const struct generic_data pawr_answer_twice = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_slow,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_slow),
+	.send_param = pawr_answers_twice,
+};
+
+static const struct generic_data pawr_answer_refused = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_param = pawr_answers_refused,
+};
+
+static void pawr_answer_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct pawr_answer *answer = user_data;
+
+	tester_print("Set PA Subevent Data: %s (0x%02x)",
+					mgmt_errstr(status), status);
+
+	if (status != answer->status) {
+		tester_warn("Expected status 0x%02x", answer->status);
+		tester_test_failed();
+		return;
+	}
+
+	if (status == MGMT_STATUS_SUCCESS &&
+			(length != sizeof(pa_instance_1) ||
+			memcmp(param, pa_instance_1, length))) {
+		tester_warn("Unexpected return parameters");
+		tester_test_failed();
+		return;
+	}
+
+	test_condition_complete(data);
+}
+
+static void pawr_data_request_callback(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+	const struct pawr_answer *answer = test->send_param;
+
+	/* Only the first request of the train is answered */
+	if (!data->mgmt_alt_ev_id)
+		return;
+
+	mgmt_unregister(data->mgmt_alt, data->mgmt_alt_ev_id);
+	data->mgmt_alt_ev_id = 0;
+
+	if (length != sizeof(pawr_data_request_all) ||
+			memcmp(param, pawr_data_request_all, length)) {
+		tester_warn("Unexpected data request:");
+		util_hexdump('>', param, length, print_debug, "");
+		tester_test_failed();
+		return;
+	}
+
+	for (; answer && answer->param; answer++) {
+		test_add_condition(data);
+
+		/* Not mgmt_send(), which waits for the reply to the first
+		 * command before it sends the second.
+		 */
+		mgmt_send_nowait(data->mgmt, MGMT_OP_SET_PA_SUBEVENT_DATA,
+					data->mgmt_index, answer->len,
+					answer->param, pawr_answer_callback,
+					(void *) answer, NULL);
+	}
+
+	test_condition_complete(data);
+}
+
+/* Wait for the first data request of the train and answer it */
+static void test_pawr_answer(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+
+	if (test->expect_hci_command) {
+		hciemu_add_central_post_command_hook(data->hciemu,
+						command_hci_callback, data);
+		test_add_condition(data);
+	}
+
+	data->mgmt_alt_ev_id = mgmt_register(data->mgmt_alt,
+					MGMT_EV_PA_SUBEVENT_DATA_REQUEST,
+					data->mgmt_index,
+					pawr_data_request_callback,
+					NULL, NULL);
+	test_add_condition(data);
+}
+
 static const uint8_t add_advertising_param_empty[] = {
 	0x01,			/* adv instance */
 	0x00, 0x00, 0x00, 0x00,	/* flags: none */
@@ -12710,6 +14418,458 @@ static void test_command_generic(const void *test_data)
 	test_add_condition(data);
 }
 
+static void pa_refused_data_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	tester_print("Add Extended Advertising Data: %s (0x%02x)",
+					mgmt_errstr(status), status);
+
+	if (status != MGMT_STATUS_INVALID_PARAMS) {
+		tester_warn("Expected status 0x%02x",
+					MGMT_STATUS_INVALID_PARAMS);
+		tester_test_failed();
+		return;
+	}
+
+	test_command_generic(data->test_data);
+	test_condition_complete(data);
+}
+
+/* Send Add Extended Advertising Data with scan response data, which the
+ * kernel refuses for a periodic instance, before the command of the test.
+ */
+static void test_pa_refused_data(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_DATA, data->mgmt_index,
+				sizeof(pa_ext_adv_data_scan_rsp),
+				pa_ext_adv_data_scan_rsp,
+				pa_refused_data_callback, NULL, NULL);
+	test_add_condition(data);
+}
+
+/* The set of a periodic instance which still waits for its data is left
+ * alone, and without Set Advertising handle 0x00 is not enabled. The user
+ * data is the handle of the instance, with PA_QUIET_GLOBAL if handle 0x00
+ * may be enabled.
+ */
+#define PA_QUIET_GLOBAL	0x100
+
+static bool pa_quiet_params_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	const struct bt_hci_cmd_le_set_ext_adv_params *cp = data;
+	uint8_t handle = PTR_TO_UINT(user_data);
+
+	if (len >= sizeof(*cp) && cp->handle == handle) {
+		tester_warn("Parameters set for handle 0x%02x", handle);
+		tester_test_failed();
+	}
+
+	return true;
+}
+
+static bool pa_quiet_enable_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	const struct bt_hci_cmd_le_set_ext_adv_enable *cp = data;
+	const struct bt_hci_cmd_ext_adv_set *set = data + sizeof(*cp);
+	unsigned int quiet = PTR_TO_UINT(user_data);
+	uint8_t handle = quiet;
+
+	if (len < sizeof(*cp) + sizeof(*set) || !cp->enable)
+		return true;
+
+	if (set->handle == handle) {
+		tester_warn("Handle 0x%02x enabled", handle);
+		tester_test_failed();
+	} else if (!set->handle && !(quiet & PA_QUIET_GLOBAL)) {
+		tester_warn("Handle 0x00 enabled without Set Advertising");
+		tester_test_failed();
+	}
+
+	return true;
+}
+
+static void pa_quiet_add_hooks(struct test_data *data, unsigned int quiet)
+{
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+					pa_quiet_params_hook,
+					UINT_TO_PTR(quiet));
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+					pa_quiet_enable_hook,
+					UINT_TO_PTR(quiet));
+}
+
+static void pa_quiet_adv_on_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	tester_print("Set Advertising on: %s (0x%02x)", mgmt_errstr(status),
+								status);
+
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_test_failed();
+		return;
+	}
+
+	test_command_generic(data->test_data);
+	test_condition_complete(data);
+}
+
+/* Set Advertising on, then the command of the test (Set Advertising off):
+ * the kernel advertises the instances again then.
+ */
+static void pa_quiet_adv_toggle(struct test_data *data)
+{
+	pa_quiet_add_hooks(data, 0x01 | PA_QUIET_GLOBAL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_ADVERTISING, data->mgmt_index,
+				sizeof(set_adv_on_param), set_adv_on_param,
+				pa_quiet_adv_on_callback, NULL, NULL);
+	test_add_condition(data);
+}
+
+/* Set Advertising on, then off, with instance 1 waiting for its data */
+static void test_pa_pending_adv_toggle(const void *test_data)
+{
+	pa_quiet_adv_toggle(tester_get_data());
+}
+
+static bool pa_force_suspend(struct test_data *data, bool enable)
+{
+	struct vhci *vhci = hciemu_get_vhci(data->hciemu);
+
+	tester_print("%s via force_suspend", enable ? "Suspend" : "Resume");
+
+	if (vhci_set_force_suspend(vhci, enable)) {
+		tester_warn("Unable to set force_suspend");
+		tester_test_failed();
+		return false;
+	}
+
+	return true;
+}
+
+/* The command of the test while advertising is paused */
+static void test_pa_paused_command(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	if (!pa_force_suspend(data, true))
+		return;
+
+	test_command_generic(test_data);
+}
+
+/* Pause and resume advertising: instance 2, which waits for its data, is not
+ * advertised then.
+ */
+static void test_pa_pending_resume(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	pa_quiet_add_hooks(data, 0x02);
+
+	if (!pa_force_suspend(data, true) || !pa_force_suspend(data, false))
+		return;
+
+	test_command_generic(test_data);
+}
+
+/* A second MGMT socket for commands which have to reach the kernel while it
+ * waits for the controller: a command written to it is handled before the
+ * write returns, where one sent through the mainloop is not.
+ */
+static struct io *pa_raw_io;
+static uint16_t pa_raw_opcode;
+
+static bool pa_raw_send(uint16_t opcode, uint16_t index, const void *param,
+								uint16_t len)
+{
+	uint8_t buf[MGMT_HDR_SIZE + 32];
+	struct mgmt_hdr *hdr = (void *) buf;
+
+	if (!pa_raw_io || len > sizeof(buf) - MGMT_HDR_SIZE)
+		return false;
+
+	hdr->opcode = cpu_to_le16(opcode);
+	hdr->index = cpu_to_le16(index);
+	hdr->len = cpu_to_le16(len);
+	memcpy(buf + MGMT_HDR_SIZE, param, len);
+
+	return write(io_get_fd(pa_raw_io), buf, MGMT_HDR_SIZE + len) ==
+							MGMT_HDR_SIZE + len;
+}
+
+/* The answer to the last of the queued commands, which has to be Busy, then
+ * the command of the test
+ */
+static bool pa_raw_read(struct io *io, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	uint8_t buf[512];
+	const struct mgmt_hdr *hdr = (void *) buf;
+	const struct mgmt_ev_cmd_status *ev = (void *) (buf + MGMT_HDR_SIZE);
+	uint16_t event;
+	ssize_t len;
+
+	len = read(io_get_fd(io), buf, sizeof(buf));
+	if (len < (ssize_t) (MGMT_HDR_SIZE + sizeof(*ev)))
+		return true;
+
+	event = le16_to_cpu(hdr->opcode);
+	if ((event != MGMT_EV_CMD_COMPLETE && event != MGMT_EV_CMD_STATUS) ||
+			le16_to_cpu(ev->opcode) != pa_raw_opcode)
+		return true;
+
+	tester_print("%s: %s (0x%02x)", mgmt_opstr(pa_raw_opcode),
+					mgmt_errstr(ev->status), ev->status);
+
+	if (ev->status != MGMT_STATUS_BUSY) {
+		tester_warn("Expected status 0x%02x", MGMT_STATUS_BUSY);
+		tester_test_failed();
+	} else {
+		test_command_generic(data->test_data);
+		test_condition_complete(data);
+	}
+
+	pa_raw_io = NULL;
+	io_destroy(io);
+
+	return false;
+}
+
+static bool pa_raw_open(uint16_t opcode)
+{
+	struct sockaddr_hci addr;
+	int fd;
+
+	fd = socket(PF_BLUETOOTH, SOCK_RAW | SOCK_CLOEXEC | SOCK_NONBLOCK,
+								BTPROTO_HCI);
+	if (fd < 0)
+		return false;
+
+	memset(&addr, 0, sizeof(addr));
+	addr.hci_family = AF_BLUETOOTH;
+	addr.hci_dev = HCI_DEV_NONE;
+	addr.hci_channel = HCI_CHANNEL_CONTROL;
+
+	if (bind(fd, (struct sockaddr *) &addr, sizeof(addr)) < 0) {
+		close(fd);
+		return false;
+	}
+
+	pa_raw_io = io_new(fd);
+	if (!pa_raw_io) {
+		close(fd);
+		return false;
+	}
+
+	io_set_close_on_destroy(pa_raw_io, true);
+	io_set_read_handler(pa_raw_io, pa_raw_read, NULL, NULL);
+	pa_raw_opcode = opcode;
+
+	return true;
+}
+
+/* The kernel waits for the answer to Write Local Name: the commands are
+ * queued behind Set Local Name, in this order.
+ */
+static bool pa_queued_adv_on_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	struct test_data *test = tester_get_data();
+
+	if (!pa_raw_send(MGMT_OP_ADD_PERIODIC_ADV_PARAMS, test->mgmt_index,
+					pa_params, sizeof(pa_params)) ||
+			!pa_raw_send(MGMT_OP_ADD_EXT_ADV_DATA,
+					test->mgmt_index, pa_ext_adv_data,
+					sizeof(pa_ext_adv_data)) ||
+			!pa_raw_send(MGMT_OP_SET_ADVERTISING, test->mgmt_index,
+					set_adv_on_param,
+					sizeof(set_adv_on_param))) {
+		tester_warn("Unable to queue the commands");
+		tester_test_failed();
+	}
+
+	return true;
+}
+
+/* Queue Set Advertising behind the commands which make instance 1 periodic
+ * and start its train, on a controller with a single advertising set: it is
+ * checked again when its turn has come.
+ */
+static void test_pa_queued_adv_on(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	if (!pa_raw_open(MGMT_OP_SET_ADVERTISING)) {
+		tester_warn("Unable to open a second MGMT socket");
+		tester_test_failed();
+		return;
+	}
+
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_WRITE_LOCAL_NAME,
+					pa_queued_adv_on_hook, NULL);
+
+	mgmt_send_nowait(data->mgmt, MGMT_OP_SET_LOCAL_NAME, data->mgmt_index,
+				sizeof(set_adv_set_local_name_param),
+				set_adv_set_local_name_param, NULL, NULL, NULL);
+	test_add_condition(data);
+}
+
+static const uint8_t pa_add_advertising_1m[] = {
+	0x01,			/* adv instance */
+	0x80, 0x00, 0x00, 0x00,	/* flags: secondary channel LE 1M */
+	0x00, 0x00,		/* duration: default */
+	0x00, 0x00,		/* timeout: none */
+	0x00,			/* adv data len */
+	0x00,			/* scan rsp len */
+};
+
+static bool pa_raw_with_data;
+
+static bool pa_queued_behind_params_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	struct test_data *test = tester_get_data();
+	bool ok;
+
+	ok = pa_raw_send(MGMT_OP_ADD_PERIODIC_ADV_PARAMS, test->mgmt_index,
+						pa_params, sizeof(pa_params));
+
+	if (pa_raw_with_data)
+		ok = ok && pa_raw_send(MGMT_OP_ADD_EXT_ADV_DATA,
+					test->mgmt_index, pa_ext_adv_data,
+					sizeof(pa_ext_adv_data));
+
+	if (pa_raw_opcode == MGMT_OP_ADD_ADVERTISING)
+		ok = ok && pa_raw_send(MGMT_OP_ADD_ADVERTISING,
+					test->mgmt_index, pa_add_advertising_1m,
+					sizeof(pa_add_advertising_1m));
+	else
+		ok = ok && pa_raw_send(MGMT_OP_ADD_EXT_ADV_PARAMS,
+					test->mgmt_index, pa_ext_adv_params,
+					sizeof(pa_ext_adv_params));
+
+	if (!ok) {
+		tester_warn("Unable to queue the commands");
+		tester_test_failed();
+	}
+
+	return true;
+}
+
+/* Queue a command which sets up instance 1 again behind Add Periodic
+ * Advertising Parameters for it, and behind Add Extended Advertising Data if
+ * the train is to run: the instance is periodic when the turn of the command
+ * has come, which is refused then and leaves the instance.
+ */
+static void pa_queue_behind_params(uint16_t opcode, bool with_data)
+{
+	struct test_data *data = tester_get_data();
+
+	if (!pa_raw_open(opcode)) {
+		tester_warn("Unable to open a second MGMT socket");
+		tester_test_failed();
+		return;
+	}
+
+	pa_raw_with_data = with_data;
+
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_WRITE_LOCAL_NAME,
+					pa_queued_behind_params_hook, NULL);
+
+	mgmt_send_nowait(data->mgmt, MGMT_OP_SET_LOCAL_NAME, data->mgmt_index,
+				sizeof(set_adv_set_local_name_param),
+				set_adv_set_local_name_param, NULL, NULL, NULL);
+	test_add_condition(data);
+}
+
+static void test_pa_queued_params(const void *test_data)
+{
+	pa_queue_behind_params(MGMT_OP_ADD_EXT_ADV_PARAMS, true);
+}
+
+static void test_pa_queued_ext_params(const void *test_data)
+{
+	pa_queue_behind_params(MGMT_OP_ADD_EXT_ADV_PARAMS, false);
+}
+
+static void test_pa_queued_add_adv(const void *test_data)
+{
+	pa_queue_behind_params(MGMT_OP_ADD_ADVERTISING, false);
+}
+
+static void pawr_suspended_request(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_warn("Subevent data request while suspended");
+	tester_test_failed();
+}
+
+static void pawr_suspended_resume(void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	mgmt_unregister(data->mgmt_alt, data->mgmt_alt_ev_id);
+	data->mgmt_alt_ev_id = 0;
+
+	if (pa_force_suspend(data, false))
+		tester_test_passed();
+}
+
+static void pawr_suspended_data_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_print("Add Extended Advertising Data: %s (0x%02x)",
+					mgmt_errstr(status), status);
+
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_test_failed();
+		return;
+	}
+
+	tester_wait(2, pawr_suspended_resume, NULL);
+}
+
+/* Suspend, set up a train with responses, and resume some periodic
+ * advertising intervals later: the host has not been asked for subevent data
+ * meanwhile. The wake reason does not tell, as the answers to the commands
+ * count as unexpected events already.
+ */
+static void test_pawr_suspended_setup(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	if (!pa_force_suspend(data, true))
+		return;
+
+	data->mgmt_alt_ev_id = mgmt_register(data->mgmt_alt,
+					MGMT_EV_PA_SUBEVENT_DATA_REQUEST,
+					data->mgmt_index,
+					pawr_suspended_request, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_PARAMS, data->mgmt_index,
+				sizeof(pa_ext_adv_params), pa_ext_adv_params,
+				NULL, NULL, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				data->mgmt_index, sizeof(pawr_params),
+				pawr_params, NULL, NULL, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_DATA, data->mgmt_index,
+				sizeof(pa_ext_adv_data), pa_ext_adv_data,
+				pawr_suspended_data_callback, NULL, NULL);
+}
+
 static void test_command_rfkill_blocked(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
@@ -13927,6 +16087,100 @@ static const uint8_t resume_state_param_non_bt_wake[] = {
 	0x00
 };
 
+/* A suspended host is not asked for subevent data, and the train is back after
+ * the resume.
+ */
+static const struct generic_data pawr_suspend_resume = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.expect_alt_ev = MGMT_EV_CONTROLLER_RESUME,
+	.expect_alt_ev_param = resume_state_param_non_bt_wake,
+	.expect_alt_ev_len = sizeof(resume_state_param_non_bt_wake),
+};
+
+static void pawr_resume(void *user_data)
+{
+	pa_force_suspend(tester_get_data(), false);
+}
+
+/* Suspend for some periodic advertising intervals, then resume: the controller
+ * has not asked for subevent data meanwhile, which would be an unexpected wake
+ * reason.
+ */
+static void test_pawr_suspend_resume(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	test_command_generic(test_data);
+
+	if (!pa_force_suspend(data, true))
+		return;
+
+	tester_wait(2, pawr_resume, NULL);
+}
+
+static void pawr_resume_request(void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	if (!pa_force_suspend(data, false))
+		return;
+
+	test_pawr_answer(data->test_data);
+}
+
+/* The train asks for subevent data again once the host has resumed */
+static void test_pawr_resume_request(const void *test_data)
+{
+	if (!pa_force_suspend(tester_get_data(), true))
+		return;
+
+	tester_wait(1, pawr_resume_request, NULL);
+}
+
+static const uint8_t pa_add_advertising_2[] = {
+	0x02,			/* adv instance */
+	0x00, 0x00, 0x00, 0x00,	/* flags: none */
+	0x00, 0x00,		/* duration: default */
+	0x00, 0x00,		/* timeout: none */
+	0x00,			/* adv data len */
+	0x00,			/* scan rsp len */
+};
+
+static const struct setup_mgmt_cmd pa_setup_periodic_other[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params,
+		.send_len = sizeof(pa_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_ADVERTISING,
+		.send_param = pa_add_advertising_2,
+		.send_len = sizeof(pa_add_advertising_2),
+	},
+};
+
+/* A periodic instance which waits for its data is not done because another
+ * instance has been added: its parameters can still be set.
+ */
+static const struct generic_data pa_params_after_other = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic_other,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic_other),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+};
+
 static const struct generic_data suspend_resume_success_1 = {
 	.setup_settings = settings_powered,
 	.expect_alt_ev = MGMT_EV_CONTROLLER_SUSPEND,
@@ -16279,6 +18533,307 @@ int main(int argc, char *argv[])
 				setup_add_ext_adv_on_off,
 				test_command_generic);
 
+	test_bredrle52("Add Periodic Adv Params - Success",
+				&pa_params_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Success (2nd instance)",
+				&pa_params_success_2,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Not powered",
+				&pa_params_not_powered,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - No instance",
+				&pa_params_no_instance,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Connectable",
+				&pa_params_connectable,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Legacy PDUs",
+				&pa_params_legacy,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Interval too short",
+				&pa_params_short_interval,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Min above max interval",
+				&pa_params_min_above_max,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle50("Add Periodic Adv Params - Not supported (5.0)",
+				&pa_params_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - PAwR not supported (5.2)",
+				&pawr_params_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - PAwR Success",
+				&pawr_params_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - PAwR too many subevents",
+				&pawr_params_too_many_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Longer command",
+				&pa_params_long_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Longer command, not zero",
+				&pa_params_long_set_invalid,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52_full("Add Periodic Adv Params - Advertising paused",
+				&pa_params_advertising,
+				setup_command_generic, test_pa_paused_command,
+				10);
+
+	test_bredrle52_full("Add Ext Adv Params - Queued behind periodic",
+				&pa_queued_params,
+				setup_command_generic, test_pa_queued_params,
+				10);
+
+	test_bredrle52_full("Set Advertising - Off with pending periodic",
+				&pa_pending_adv_off,
+				setup_command_generic,
+				test_pa_pending_adv_toggle, 10);
+
+	test_bredrle52_full("Resume - Pending periodic instance",
+				&pa_pending_resume,
+				setup_command_generic, test_pa_pending_resume,
+				10);
+
+	test_bredrle60("Add Periodic Adv Params - Again before the data",
+				&pa_params_again,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Scannable",
+				&pa_params_scannable,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Instance advertising",
+				&pa_params_advertising,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Train running",
+				&pa_params_train_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - PAwR values, no subevents",
+				&pa_params_pawr_values_no_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - Subevent interval too short",
+				&pawr_params_short_subevent_interval,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - Subevents beyond interval",
+				&pawr_params_subevents_beyond_interval,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - No response slot delay",
+				&pawr_params_no_slot_delay,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - Slots beyond the subevent",
+				&pawr_params_slots_beyond_subevent,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Data - Periodic Success",
+				&pa_start_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Data - Periodic with scan response",
+				&pa_start_scan_rsp,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Data - Periodic after a refused one",
+				&pa_refused_start,
+				setup_command_generic, test_pa_refused_data);
+
+	test_bredrle52("Add Ext Adv Params - Periodic instance",
+				&pa_ext_adv_params_periodic,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Params - Periodic train running",
+				&pa_ext_adv_params_train_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Advertising - Periodic train running",
+				&pa_add_advertising_train_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle50("Add Periodic Adv Data - Not supported (5.0)",
+				&pa_data_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Success",
+				&pa_data_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Success (train running)",
+				&pa_data_success_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Not periodic",
+				&pa_data_not_periodic,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Invalid length",
+				&pa_data_invalid_len,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Invalid structure",
+				&pa_data_invalid_structure,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Data - Instance with subevents",
+				&pa_data_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Remove Advertising - Periodic Success",
+				&pa_remove_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Remove Advertising - Periodic Success (All)",
+				&pa_remove_all_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Remove Advertising - PAwR Success",
+				&pawr_remove_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Remove Advertising - Periodic after a refused command",
+				&pa_refused_remove,
+				setup_command_generic, test_pa_refused_data);
+
+	test_bredrle52("Add Periodic Adv Params - Instance with a timeout",
+				&pa_params_timeout,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52_full(
+			"Add Ext Adv Params - Queued behind periodic params",
+				&pa_queued_behind_params,
+				setup_command_generic,
+				test_pa_queued_ext_params, 10);
+
+	test_bredrle52_full("Add Advertising - Queued behind periodic params",
+				&pa_queued_behind_params,
+				setup_command_generic,
+				test_pa_queued_add_adv, 10);
+
+	test_bredrle60_full("Resume - PAwR set up while suspended",
+				&pawr_suspended_setup,
+				NULL, test_pawr_suspended_setup, 10);
+
+	test_bredrle60("Set Advertising - On with single-set PAwR train",
+				&pawr_1_set_adv_on,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set Advertising - On with single-set PAwR pending",
+				&pawr_1_set_pending_adv_on,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52_full("Set Advertising - On single-set queued periodic",
+				&pa_1_set_queued_adv_on,
+				setup_command_generic, test_pa_queued_adv_on,
+				10);
+
+	test_bredrle60_full("Resume - PAwR events masked",
+				&pawr_suspend_resume,
+				setup_command_generic,
+				test_pawr_suspend_resume, 10);
+
+	test_bredrle60_full("Resume - PAwR data request",
+				&pawr_data_request,
+				setup_command_generic,
+				test_pawr_resume_request, 10);
+
+	test_bredrle60("Set Powered - Off with PAwR train",
+				&pawr_power_off,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - After another instance",
+				&pa_params_after_other,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Set Low Energy - Off with periodic train",
+				&pa_le_off,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Set Powered - Off after a refused periodic start",
+				&pa_refused_power_off,
+				setup_command_generic, test_pa_refused_data);
+
+	test_bredrle60("Set PA Subevent Data - No subevents",
+				&pa_subevent_data_no_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Set PA Subevent Data - Not supported (5.2)",
+				&pa_subevent_data_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Not powered",
+				&pa_subevent_data_not_powered,
+				NULL, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No entries",
+				&pa_subevent_data_no_entries,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Entry beyond the packet",
+				&pa_subevent_data_short_entry,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Octets after the entries",
+				&pa_subevent_data_trailing,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No such subevent",
+				&pa_subevent_data_no_such_subevent,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No such response slot",
+				&pa_subevent_data_no_such_slot,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Subevent twice",
+				&pa_subevent_data_subevent_twice,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Too many entries",
+				&pa_subevent_data_too_many,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No request",
+				&pa_subevent_data_no_request,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("PA Subevent Data Request - Success",
+				&pawr_data_request,
+				setup_command_generic, test_pawr_answer);
+
+	test_bredrle60("Set PA Subevent Data - Success",
+				&pawr_answer_success,
+				setup_command_generic, test_pawr_answer);
+
+	test_bredrle60("Set PA Subevent Data - Success (two commands)",
+				&pawr_answer_two,
+				setup_command_generic, test_pawr_answer);
+
+	test_bredrle60_full("Set PA Subevent Data - Sent twice",
+				&pawr_answer_twice,
+				setup_command_generic, test_pawr_answer, 5);
+
+	test_bredrle60("Set PA Subevent Data - Success after a refused one",
+				&pawr_answer_refused,
+				setup_command_generic, test_pawr_answer);
 
 	/* MGMT_OP_SET_DEVICE_ID
 	 * Using Bluetooth SIG for source.
-- 
2.47.3

