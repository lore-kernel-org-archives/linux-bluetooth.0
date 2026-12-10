Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921435;
	b=5Bf3JexPDpLwj4gsPvqCzHjDXbH6mQLisp6qP0A9MM+UXR53EQVE8qomFEYiJZsshbw7
	 Qf8Q9OXGPzO/g+0VgafEhCbJStJuKd1xC5SS2yhMhn94QeT4+rvB4U+aRf5Bke6JE+smq
	 NSEIKasgAGGbe9+53yvSfxXxPfkqhwwZrFTLHZIwrK/6DqTN7LRGO/lNy2vzs4IjPLQvm
	 4TNPzxECylAlHq8WqoJO0MWY9axTugH5WyG8/4EJmr1pSHLmsb2xuJ9bH0NHkJ7c4Og7W
	 1WUST96OICx5fPODm2hExRiDJitP78H8nrf1PvwfybbjC+rKIo+Wsi2Z++iBpH9/tww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
	b=yyjWQF8ha7EMFHhu108J9t3BSYQ4jwEXhIRlfXZAEEgCUOKL0J2HnP5rlNMFXky6Uq5Z
	 lFuyQt4zNTJFf+UGGSnlZL37Z1am6Q20Pf8QmzGNBSLJqKjiLHpt7DlITbB9R9MbFDMLe
	 xtXYdovcGuwinTE21pGFpdr1Oe1UtRERanq18H1nh90v+vagoDAfw6DGq7tKQDVwDeiYi
	 Jogg6Tml4s35S4PaqCMTDL/KwjKBCg3qSVy7gcVOM1636+H4hShY5xCwAEje/6/M5rsfJ
	 QW/MB5XaA41rul+NvTgS/51StIKlKwMcLQBqiN0kA4blMHdKGwuWuGKzFJKKl6Mm0/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HR5FhUHn;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB17606A339
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB17606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HR5FhUHn
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e1408dc59so1043697241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921434; x=1797526234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=HR5FhUHnvexDt4BQBHqLzyV0WIIaLLtk9AaxHWf1uEfnKCrbs2xJL8oujHrjW59dqc
         W/o+eEilOl8tCz2MIulosAh3NmyhdZEvlfGeP1lOEMPih/5n5unnG/zq5ZriWJKc47Pe
         2B2TEsBWUnFaT3xFsZdTo5Z0CLF2hif3gvZggtRcbSUT9yL0rSSKy1huTs6/s39Aau5H
         hPtMLL9wjoy07vVGM9WEKQ5UmAofAll37lroh8NsP3ZYCemDvLicX2Q88MmNbWl2aWDb
         W+zrK00mIJBp6e0/nN1S0Iks6zGuuuthrxU2jbX62AhAikwQWrzjzRg+tDlFqmjsXxLP
         ZoYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921434; x=1797526234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=fDubPvfyyapBmDqfC0NGc2np9R67/C/222/yVjt2RcLt7O+nN/ZC8XNNDCCAvm3+lg
         fyxGzHK7yoFPf2BhlxaU9I0uArabkyz/YkQIMmuArVO/ggkf5d7485bnYQ7CHBoI1r3W
         sKORk4jkeuH7TyIcEK8jFdasG3bpFNVPJTYlFRyG4wOhCxL+pY7Eut1VeBZEAqt4WJRR
         +KtJP6GlfWQwqoGJh7HjsShv37p5H3cTaKXrckhgBJNwMw01bwim2ICARr/cir5ZOkzH
         w3wC8rUQY0VUPWQN1ZgCyWt2uBJx9V/V4WBmsCmOGTvIP4QIhSrjGmGRxVWaaOf/PhRs
         iA6A==
X-Gm-Message-State: AB4q+uEH4fhDgzxdq0gi3lPQoNvoUwHI6Ba0rlxNavtTAtIX9PeqAWoX
	nCmPmSl7x9OqBMIsAhxwFDm5ItodJeq7vniRsudbblHV4WmDz00ShVqLr6ReR1bB
X-Gm-Gg: AZFdTZeU6rnmmIXIiOHX++UExMvaUhz4ihuvWG6ZXGbnWdAyatNwwaIEDikikO2UFNv
	tzQhINB9/fsvOOA6gu34LNvMQdyYjQT//Zwx+djZvu2zhzRxF0/Nq4QAOpc2NbqB2lLcl6GguDr
	c3r1WTlwuNA+xvl86zJx5iAbVP1cF7e28RFsqE2Ku0V1v9hdVXNaEj9C1MR5vzObXX1bysZhnuM
	i6A9avLFnRyrI6oe0U9vzdMMy81i8RvEp6rWlWlFGDWqpYHoye809TP3RKTkUKTC2mVFojBb2oc
	nD+pH28rEHv6YvpFoPyTMmz7JLauPLjpCvQXM7LiIvX518MMGwLrnerDZYRRUwEKZ/tffy2Pnia
	72HVkWriXW1DsCVv8R1ORhIo/n3k0ZBWmMm5+2ar1pmRLopQf2HU2y2iA0CQzgQItdNJQoNvaBe
	BR/ntC1qcFBRSKrcNQw2mWrzB3ZJDTpVLWvKid9IXhE1PdZ4PncuI/VYAGn2VwC4P0sGxBVXf7N
	rvkuHANaM3q4CzP7Md4H1jrrHhHUgR/k3+NNd4VHMwETO4bJ19sQShG6Kiut4V3IL818OENVYsT
	P6srX2sxKxDmLLcFsDkIy1kGj8tDTCNGpNEa6TG3AOsOjDGVGGOpqnCkwLfSOFF+wKzXnCIXcSP
	Q4QsBa4/oR6T+6M0OxDLussIDlj+e6C68+2EwBTnt59bR7EmE3toZM+8=
X-Received: by 2002:a05:6102:604c:b0:7db:28b6:e598 with SMTP id ada2fe7eead31-7db48fbdaddmr3561283137.24.1796921434208;
        Thu, 10 Dec 2026 08:50:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases
Date: Thu, 10 Dec 2026 11:49:46 -0500
Message-ID: <20261210165003.3579200-23-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

