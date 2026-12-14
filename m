Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269608;
	b=3jap3dQVT4nbZ5ap85jGkmDFT8i6jAVaiC00uOMC0XMz+DtpA9xT5/ShBas7uR8TWAIu
	 PJbiC7XlREGw+ln3kT0RCJBkKsLW1BRi5U6meS3oq2htdRLAYjSWG7xavSTyAhXL2opN0
	 EIr4eSy6Qmk1yR0S70+8uM1gAfvvVfCbQ5fQm55GmsC1dCtm+gmEOwy0YFLxq2YrUpcOd
	 hxUYxQy3j31cHkp6py2N5xcCfiz/hgpwi2BudGzwgyolwHBAzr4v1CQUhKvgKi35P6/CP
	 TTXPgQ3SfCcOGj8zjnbYjdBeyzSOuIHlXmKBgUIu4JFr//LCmYWZWZxREO4Sbs3eIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
	b=LsrIa6Qy6YSTVShbCuATzpzXaoztjhckAisBYYJ/3xKveXgDgSDuBS7Hkfxx5JP4ieX2
	 dUTokRMz5ptBLvm56OCvLr48HrehXU40qrGXsQwzyhUElLmiIrhCBwDQ7454v8vGgA/GT
	 97wtc1LR8rcX5DLcAUvMErbEvhL7G5+EPzW5MqcyyG9AYrtjN4SJHcs1x8MOWRjqTe6t4
	 XGuMu75Qh6jlJn3mUGfYbPWI6N1M7sHKFBHrJ86HwWx3PBz0yxMi8K4Ph3oX5LAVI6FAp
	 OSNp/aj33WZ1eO/6X9zbneyeHIs1sh6wNREBcC+i+kuzwajR0vmW9HZd2eQLCTZCvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc3sb5yT;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8280E606A693
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8280E606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc3sb5yT
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7db17787a16so886960137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269603; x=1797874403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=nc3sb5yTozrkt3SVuvC9CARnzELXmBdCuQhyjyGlc/hWd4L2QNBRgVjAgiYVgHnKLh
         va4HVH+zC6VDAxJmFovMMAxSHlDNKkSzjawHCIum+qbD3t8+vLdekKUlFtYZDTZukDXG
         cV5O/uvlg6VK3rau+Wcm6Pgo0sVZS496luv5Ev2lNdEKqFXiHkyJ2V3cOWI7Ly4SPYw+
         +2HtI4NDd0zMbrpCWua0MpM3jTMveIMqAo7g0/TPuF7bjvx3faSKtJ0ZMbIeQvmTb03o
         16lA39zNBKzMDTiIhDtFQeItc4jsd75sMj8DIPFZEONXF9toLOT6ThEp0czrbhb9tKve
         WAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269603; x=1797874403;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=azwautrMY/M0nNWZJHvQgWzcs2k7D8F9JXSabRoGzR6NDcMLgFlWeHKdQFkeb4yu09
         xl1xNE0leoxSjeYIxk2URoPOrUsLwOplQUZ6eCctza2xCgRhx5rogZsBbiowwrxeJVDA
         v6+ahQ2T2d4ymt1cPsaur+PJbWFmUoBr/XqYMXutL3lQFEjWex0A6Y7yj4+QmzwlyI3d
         2seft5ptJ854gb09DrcjECRHa0TBpbKRZtcf5KJAEfnuf2RAdC6jx2VtG+5GjPu4dbkQ
         CJT8AUFbOQySnuDvNwetmi+gaUIC9DnR/XYKze6qsiAYTzSU1UvukyQBfu1P8wn6BEmo
         zIHA==
X-Gm-Message-State: AB4q+uFFGsujsywXxRitYNzib1CRqVZcp4bkPplX8Q3+u8kaTEOhJo5e
	Co7F8lX778jJI0M6qm7fr2R3YlKidLgLGRe+ZT/NmEzbwMxt9QSNzhr/byr5n6C7
X-Gm-Gg: AZFdTZdLw9UT0rqYVT6jdZNx2z8pB3JyaEthlMjYxyJBP1uDr2NIUSzRo7vQj6I/8cj
	OJCkGaTQ8vYcZVkAZBSYGFu9CtL8aoHfryQq2yV+jx7tYi9tpzEpSJzyLqN3Cv2bw57fpEAMQGb
	bNO/Jr60ORKtKSO65lZPsSGVBjrja5/KyGjic0HJX7mI9LWUneGJERMBj5H8YRGRc299jj9LKr1
	ipIclIHc7+zXcq7uji8KgNM3OLNyOltruxr54NqxtC3B6LFHqWbbaZtKRAQuE7VNTU8/UpzUHJI
	GEXxLgtgguhieUtlcMH0janfKJr2MO08vmlazxDsEhBn3064OJq2Dhqi9z6tnbnxwIC5CqvcWEY
	+fMUJhPtENOUlvxXmLTlnI0bCEm+CjAvckNakVv5iosmAtVUtRUEFgmN2Zbrb5AhTXCtGYzRjal
	+peBNhBDWTA58jZnro1d0D227UT45QV5HQp1XdCvI/4ovy6+V5EHzAYfqt4wJCbhnRyWd9nyYSs
	tTyZUrNiBMyzsEeRMoLbza1PQQ+yvlEXeVsxlJxKpwOyxKfhp+gjGorDKB1lAv8nGwf5kbuNH4O
	Sj8mGUqq/ujWaQKKLedU45CQWaKaz3wec6PoDirUyqXbXfdjdtZSvQqmXptFOuWM9BKS0G75IOm
	yjaJfi1mEJG+6UP/KroNymmgYgSDkhGy73k64XJVcbymyw/OwMsGbKR3hoXxckCN6j5C+X6WcE2
	gZ
X-Received: by 2002:a05:6102:2d0e:b0:7db:320c:8f33 with SMTP id ada2fe7eead31-7db8df47a07mr3199343137.20.1797269603384;
        Mon, 14 Dec 2026 09:33:23 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.22
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:23 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases
Date: Mon, 14 Dec 2026 12:32:37 -0500
Message-ID: <20261214173255.1070867-23-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Describe an A2DP stream running while the source inquires for a third
host, and while it pairs with and receives reports from a HoG device.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-a2dp.rst | 45 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index c86367d99c17..ee56c9ce832a 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -202,3 +202,48 @@ test_a2dp_open_collision
 	The policy plugin only retries A2DP for devices which also have
 	AVRCP, which is why `bluetoothd` on host1 is left with its AVRCP
 	records.
+
+test_a2dp_inquiry
+-----------------
+
+:Setup: As in `SETUP`_, with a third host running `bluetoothctl` with
+	``client/scripts/gap-discoverable.bt``, see **functional-gap(7)**.
+
+:Steps:
+	1. Pair, connect and acquire the transport, as in
+	   test_a2dp_transport_acquire.
+	2. Central: ``scan bredr``, while streaming.
+	3. Central: ``scan off``, then ``transport.show <transport>``.
+
+:Expected:
+	1. The transport moves to ``State: active``.
+	2. ``Device <host2 bdaddr>`` is reported.
+	3. The transport is still ``State: active``.
+
+test_a2dp_hog
+-------------
+
+:Setup: As in `SETUP`_, with the central also running `bluetoothd` with
+	``ExportClaimedServices = read-write``, and a third host running
+	`bluetoothctl` with ``client/scripts/hog-device.bt`` and
+	``ControllerMode = le``, see **functional-hog(7)**.
+
+:Steps:
+	1. Pair, connect and acquire the transport, as in
+	   test_a2dp_transport_acquire.
+	2. Central: ``agent NoInputNoOutput`` and ``default-agent``, then
+	   ``scan on`` and ``pair <host2 bdaddr>`` once found, while
+	   streaming.
+	3. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	4. host2 notifies the keyboard reports of test_hog[no-sci].
+	5. Central: ``transport.show <transport>``.
+
+:Expected:
+	1. The transport moves to ``State: active``.
+	2. ``Pairing successful`` and ``ServicesResolved: yes``.
+	3. ``Notify started``.
+	4. Each report is notified to the central, in order.
+	5. The transport is still ``State: active``.
+
+:Notes: Checks a HID device can be discovered, paired and used over LE
+	while an A2DP stream runs over BR/EDR.
-- 
2.56.1

