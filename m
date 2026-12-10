Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921443;
	b=wCwvtDVgLLJfIrsTHurLs2sWL0RLY/9o1BJ8gcsPq0AuxFICoONAzm0b8P+vfN/it93q
	 bNsiXHsTlciYJ1WqzhhB2GfAxgDhjW4tFrK6RdD9z/GkXiygJQF9kzZNl3g2E2kLxL7T0
	 pt9TFgR+47/VtzC9k7Tu/+3aQ7LtzDHD411nKf/cTLY3OzZPJUA6JoC6Z8vNidZ0FAdhk
	 jOakzcpANMgQ/yaivp6+u8fpqAzWWY+LoF6o9SL/tIZ++/W0AmqZXVpeRon3FZy901pVR
	 j+z9rXQUzjonT+27DSFX/xzNfkgS+wtRiNPEg/LVrYlHhbv487S5Xs+sRBFnAcH+AVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
	b=EB3QjfDOEj8eEXn6SC8DguT1G0uf1mpSf1hTOH96X7RgcoEVo4TZ+4CNV6ve2ER4noYx
	 HzUJCge8SKksKxDtRgFtq7ygL0TD8gjV3Use3GS+wOPjV+wYyYBk46cQOAzA1QB0g6xB7
	 wMTCNWhn5q9ZdRyrNvvcT5irMpKl8HXp3c0D5mcOQrWSmuoeqqQBEQ6BbN/Tu1F9hgaRR
	 16DpaeKeB+B0Hk/2SGBOoJVtXap3naSwBcke5is3Q2zmZ3gpspfx+Gcus1/FPsKOO88in
	 KVYFlqBSU9kQPjTIzZiIajQfK5AQChmTmWmwo9I4WHe2jEODoy1FZrsAJFYFt2/LauQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iRVyTmpr;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E80606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E80606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iRVyTmpr
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db1113ab5eso39328137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921441; x=1797526241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=iRVyTmprd2t1VLJHx11vXpOk7IDTzQ2PYHU42LbwGf5wwQI9nyAOSGuyYyWsOaEtMp
         98f64ElI+kmlBmFQ5ZyO4uyX/CFcKQwt/tbvYOkpb+4mj7UAOPAaz5zvHOglfXolHxFE
         9j9d4nBczbCUYVVMIeg5qJUwX52T4lNiFRHynA+f/QPTPWyDgawPcSUv20jugCiY9AC/
         dCUNQBufYHCcx2AwwohbYrWpdeNAtRNWCyDCXRhUbC6yJ3PC2QhV5G9uVhoMYGWB8qqr
         MEKT/i5Sj6rfKSfeqUxgHf1jxi7y3aDCAhPA19NdoAmGiVbiuW8fEVTj/92mLlDAhrjW
         bsfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921441; x=1797526241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=14AaJEXPGR8+JNlOkzCi2NSZYqvUix20NZFvy/DafBM=;
        b=z4uJwxbG8Rw1984mkUexFg+uHsy8032ovuRlo52I29ai3mPJBtoiWWfsBwdsGGTxDb
         M4cM6E8YvrNnbvjGDS9LA6+ZheaRDoaTYaxmPBIMMg87iFcb2m7picOrdQRoSceHrnSI
         rMfj1dkd7y9Z3uFc/Hf95e0rlO7GPUvAN09tqcmC51bWK0H6PB/81Pzz2mPzk6oh3yDW
         2W+fzpiCECFnSzC3J8vY3FNsq2XkzbQlgVSZ6FyTkx6l8pLRfXqqw5Z36qGhy7J1Rwph
         Uc43UKE+pSdcwA5KaGuwxR2x7vrQc4oNYBT1EXSLRoP6lWK2C0sifiW61EeabNkZlcbS
         Wvog==
X-Gm-Message-State: AB4q+uEkj7JfpMFX5SG0jfN1gEYMnUzZG/pO3b8rashLvi/Xc4/SY+0l
	d8sV6RVeeHKRa0aXpLazVHuA+aUFivPkPIjDxZfrbKbOcHceZrluarp+ggqnm92X
X-Gm-Gg: AZFdTZeFWgaDosMTA5eNY1Ob624d2sMeiU2WkrwH3AByYwSqq5Hg3NqQ0s503bJF3U9
	iXSvTidOtpstgAjb+MZnrkBmwOml7epT/Eui8ony19ScmhUlXx7o7zetR0gsTaLmwIUgRazcF4r
	qvAcHjVinUpNC419oTj2geToPsZNB9c8HfaM1idnRsYvCm0RmaYSFq4ghmHcWch2nJWQV5082wZ
	qtHdzj9L5x+uNVO7T+7hFDTifMJBkBXAwDDwTJGk8BJBYL2BiOlRoMpFRfmis8JPzbTbb6v8DgJ
	gobxdHCAsBzsIDMpkm/igLztwM/AmOHesrMKagROaH+XR8r5NBN0zbKi1ED6R8xybZD3T7PkX9r
	zI+CPbkUy7e7LfArWXiRPO8JKqIajmMSqo4qz1zmjZK4Y9RzCQzJ6U/R+NZCJX7Gkrwc5wrjHmQ
	OM0qwcr1TD9FEl2vTfr5wIpDPEMfZzllME6sQcXfLyqNSK7V4UYkSTK5gvbdJnyMrJyaYIGyxko
	ULNZ90zWs6ozLWpLmApsyKXzSQVaLHhwDf+8hOUCraUP0pWzmVecxOBX+Jo1CzhPGvYsuq90/Tv
	HxEbtacxXWDIL49Eda1w7uelGaePtETVaakwh6bRQjmSXBBPCMDx9NtkNbm/7+G/7EhjE2u/GjD
	VavFHEMXu3DK+uRwK1EuW20jBG9Tsp6tNoUzFwdP/XbNxdnTTFZQX0Zw=
X-Received: by 2002:a05:6102:5124:b0:7db:1584:498b with SMTP id ada2fe7eead31-7db48fdb82dmr4517034137.34.1796921441329;
        Thu, 10 Dec 2026 08:50:41 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.40
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:40 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 31/39] doc/functional-a2dp: Document A2DP and HoG restart test case
Date: Thu, 10 Dec 2026 11:49:55 -0500
Message-ID: <20261210165003.3579200-32-luiz.dentz@gmail.com>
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

Describe an A2DP stream and a HoG device both reconnected once
bluetoothd of the source is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-a2dp.rst | 36 +++++++++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index ee56c9ce832a..20927648009a 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -231,9 +231,9 @@ test_a2dp_hog
 :Steps:
 	1. Pair, connect and acquire the transport, as in
 	   test_a2dp_transport_acquire.
-	2. Central: ``agent NoInputNoOutput`` and ``default-agent``, then
-	   ``scan on`` and ``pair <host2 bdaddr>`` once found, while
-	   streaming.
+	2. Central: ``agent off``, ``agent NoInputNoOutput`` and
+	   ``default-agent``, then ``scan on`` and ``pair <host2 bdaddr>``
+	   once found, while streaming.
 	3. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
 	4. host2 notifies the keyboard reports of test_hog[no-sci].
 	5. Central: ``transport.show <transport>``.
@@ -247,3 +247,33 @@ test_a2dp_hog
 
 :Notes: Checks a HID device can be discovered, paired and used over LE
 	while an A2DP stream runs over BR/EDR.
+
+test_a2dp_hog_restart
+---------------------
+
+:Setup: As for test_a2dp_hog.
+
+:Steps:
+	1. As steps 1 to 4 of test_a2dp_hog.
+	2. Restart `bluetoothd` on the central, as ``systemctl restart
+	   bluetooth`` would: stop it and start it again with the same
+	   configuration and state directory.
+	3. Central: start `bluetoothctl` again with
+	   ``client/scripts/a2dp-source-sbc.bt``, then
+	   ``connect <host1 bdaddr>`` and acquire the transport.
+	4. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``,
+	   then host2 notifies the keyboard reports.
+	5. Central: ``transport.show <transport>``.
+
+:Expected:
+	1. As for test_a2dp_hog.
+	2. ``Device <host1 bdaddr> Connected: no``, then the central
+	   connects to the HID device again on its own, as it is bonded and
+	   still advertising, and ``ServicesResolved: yes``.
+	3. ``Connection successful``, without pairing again, and the
+	   transport moves to ``State: active``.
+	4. ``Notify started``, and each report is notified to the central.
+	5. The transport is still ``State: active``.
+
+:Notes: The endpoints of `bluetoothctl` are gone with the daemon, which
+	is why it is started again to register them.
-- 
2.56.1

