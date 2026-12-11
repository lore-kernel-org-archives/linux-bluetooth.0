Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005891;
	b=0+RSxPvCq2X4dxa8w9huUgWM4/AgRmz4qVMv1QyNL1am+QMEk9bFV2vylp0rLnl0/os9
	 Gqwu7mpr6wiESnjjycdLKovAZk+zHkqB83xpiitxzpQR0pAFqTExUMc0Jy8+ybgIjpYlh
	 6p7VOFZxN0OABr8LnnozORhxzLfGQEf6sBlMzgThWJBFRVr/W1CuMO0Ql3j+wRPEmWESP
	 L+WHXzNOFfX3cU98seFxPrBXrpWEtIviDYyf69zCv4+Qqjd77r5B+AXkjV+vQclj61ChO
	 K99nIXCPL8Dun5WS3KSx3JJ27tR6YUwGDOfewzF2Zf2qR0fy4wcEluPKe6gV1jp5wQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
	b=ij5yt87r6GhHnVP+QXf/F7jXTvtbJwF43mc1RjoieCchAnCW3R05jepQIYlHRvm/wWGq
	 FtZ+tvP/HLiSivPqpcx8VS/L36SBuXQx8rh4VtgP0FJ++VzN4eURQxeR3JVUSCWJXXbFs
	 yp00PB/0iuj7G+kXi/9A4n+7p1JylZOc6aJJ9uPZT2TIEzoj2MFB0fFKIOmo/AR95yEA8
	 UM7wlMTWDTO/sL8x4xX9yx+yYiPLRfievKp3LfbQovxxFErj/xH5YWeUxUbWGGYrqBxxf
	 pv8K6Sm6Ec7TC6lglEbSK0qyTFjawv5g6sb3yA11VvD5WDar4IK7sWRqaZ/tnVztGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENLmNbcv;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 229C3606A335
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 229C3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENLmNbcv
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7db39aa0479so492387137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005890; x=1797610690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=ENLmNbcv7sPGOjdZjNbKvofqlq40eP1cWJUvCdQ/NCrzQzULSCSN8b/nlvKKjqssEH
         H+oqEbQftZkfuA5QK/EgYtWI6OaEbJMclNa9tBosvKJWGcCgPZKbQiFPrKYWK1bDnQ4j
         R3oKTSKudvYNPOj/wHEMFCQhyxbb5qE55T/56ZpV/FfRDJjGGzUaWhNUgDxx1sgIbTyO
         pZcPC4O8+H7Dd5uOV8cO5zlUTix2jJSfsxBt4kkJ0aTBfA+z9MGbFAzYrXifl/2j9Egu
         i6GmV10wCvhyjpgqKpn1S0ZVnGTzo9jHnghoKX2MUVZnMc8WFftGRvGOubF/F8ZRQmSm
         mrRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005890; x=1797610690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=elzG327HlRMiUS2fG4ZnXyeklf39rBLkX3fGgZv9wmA=;
        b=xbTmXbqao+ZBVlMud6oIbcN8WBXhT7Dt/Q0OtfAaGc7ZYvHfbXMyw1tT0xyTEgcQ6k
         EzTcwS+3eHAzyLJzk3MDm5uvYAZ1lkI2faN2Ki8Qtu4cJ4nz+mpRjNhh6iOPv31pSN4X
         MDQWdUyLSJczWMtEr5e5vq4UtZu48c9grdby3vP4Mr6nEZ3rSA9z35jALRIumnEFUI/W
         LnCaQGUrkilQ/drW7yrC9uv+Ce5SAmZkiyAQLGobd3tT3rY/Gk+AMN11QwDFimZ5tgL7
         EkQKJ2YRbXdGaExO+RHo/t/syhA5rnT1N5B48XdFki/er901WR+Fw5k3I75a4w+3P+MG
         RqTQ==
X-Gm-Message-State: AB4q+uGoeqMI7uw2o/pyFeOXNPIGMu+P3XlA3KsEIbmhImqRwVScnbfJ
	DzaSy20P0uEE9Etn6Z5+hSDVQsfXUQH2gNmnvuZMiFisXc1SMf9e0GnbuOFkb9yd
X-Gm-Gg: AZFdTZd31d10gtykV9tsX1PYFXz51H4oJgSS8X1r/Sjp19m77EQHC39xdOWCPR4XY1/
	zG1o+HC1te2dgE/JDL2DeW6Cx9eJ0Vb0TaIk/3EpqziU54L9gt8HEsO6S/1KZDFcY9Ys6ABhtdZ
	TRb0wY3fjmmlQJXoH1dvITljDVcUpumYJqKqkUUKT54ZpDZq83nAlBIG5FogtVpvbl8W2cZOsNa
	aGPxnVrFmQ+Ga+tmTG9ZMMlVLlDtpdpvjP+vSNHGt2E7fgNQuAgS2zqZQrUA/Bfxt9dRaJQZsHY
	j4HtML+TLxpdUpti1ZJSEQsh3Oulj44jcTr5XJWwAXzuxMamnOXoK6Jd7lW3hx+mS25zqWwg11I
	6thC1nDHnUpbDvvqhVyqfWVZjzB2+sjvbdcpNBHIAktXMXNRNdaW3+GycvWXSiLc11twiWG68h0
	MyKRUGemNBtD3bjQfUZ+jr7V/9gRtBr9GTuPEshPT2xWnv4bvXZRzTn8ssfYtWqf1rrujzFjzhf
	6yXkuFx7tS1CcLCB7Gq9Lc8SwrGWfmGZ9EdlpXsYiShUR2GlECSzKmtGa2p5bVrK6eSPvZ3FT3S
	BqAq6EREFL1se7oor0gcTpDBPgNf6jYSPniHq1Dv4nykFZKBbOguzMSSD6Ls01x9glCXp0jDjO3
	1ZzVPiUwRyoTq7D8ieAo8xE13FLBw4AUmqLdyJiHZsgn4eIWjuFw6FVSGG4Og60lTH7UXpWY2Fb
	Zk
X-Received: by 2002:a67:fc51:0:b0:7db:7ff1:e2ec with SMTP id ada2fe7eead31-7db7ff1fb49mr386444137.34.1797005890122;
        Fri, 11 Dec 2026 08:18:10 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.09
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:09 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 22/39] doc/functional-a2dp: Document A2DP with inquiry and HoG test cases
Date: Fri, 11 Dec 2026 11:17:26 -0500
Message-ID: <20261211161743.4125097-23-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

