Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005900;
	b=XZOXt/CvK5yuOXDkFcewWt7sMLnByCaeyDHE+yhAxjWUppPEAkWJ7x85OlfDpW1EfPOW
	 GAz2bEGDl4/LkKq/362hsrwX2jXACNqOiWjpHeT1y36XyiRv6fD8xLgk2/8SKQlEqzC4n
	 E9ckFr+I9lu21uTFj80qWlu97do5YsNAN0nJsK5lrauZ2OInjB44pjwnYymo6a2MXBaTO
	 ArixjUem9HZke2Bml8XLZRP1MB97k2J0EAjbZI2TaoWq9Ly1N29guqxM8IvMyYC26lfzz
	 UOgl0F+3LsxgMN5F/NeDtm/Vx/9EmKPDSfPT1aUNK2y8UjnqGYJnJcdhXbfts2dvUxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kzBdsqwp4GzkFtu8tzzM2Bh3CixPSeNbRjVYND2z5kA=;
	b=w7/JgU6v/fStgpLcbfV9d4wT/gmX+w40EJjMnMCAJUsIMv6qrDhU1TDBF4eNdZ5Ih/2q
	 IHm/Yf7c9PTZJIvMaUOJ2ZqMIO2LaDkHadRhw1pVJYaClPLFDujgV7TkQSCcIVlgg3LEg
	 xrnm4gyWALOHeKGP0e40bIhjQe6t9avLMFM3BPyz8r6mdB+HAo8vUPyvjDwQ/nP1d1Ka9
	 ZpwA1xw/2yJ0QNi35yQVHM0jD30E43iB29AuZIbhIkdHdX0nmVjHAV7rRG0NQ3bZ/Sf1/
	 4vDEsXWoi4EUC/LQLsUlv15+jsAMrAqNFRLv4ZRsAQmjJbNm2lx4gGTuhxLYexY3/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8+R0pxG;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60793606A687
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60793606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8+R0pxG
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-9851592ada1so255842241.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005899; x=1797610699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kzBdsqwp4GzkFtu8tzzM2Bh3CixPSeNbRjVYND2z5kA=;
        b=k8+R0pxGt+6m5QN5Yh5+k0DzNIUUikj7f6ztHl9eE98dD1ggi8lpNLAfKsSCp1DyrS
         MhBprnOdxt+o/pqbTmy1wn1rkMsONc9xW+z1ATaBxek9yAYAkAi/yTMP72A4zXmNftOf
         NrNyD0QSYXQ/sAbHp/FcqaDKcuWtu/toE7HmjpTh63Zwal2BXdKhRBkLPyyV7h/9g9QD
         rGQmQwCl2pKf7Y3OdW2qh9NyguVypK/fq7/ICDA4VFUut62rVT6gjcXI86U8vfomz6PM
         Cz0Pubnewf8dffwUeWf4ZRjppA0hNniFmpcbwX8FIm2+VPEmBcSEn4ET610qhl25Mymp
         ZEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005899; x=1797610699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kzBdsqwp4GzkFtu8tzzM2Bh3CixPSeNbRjVYND2z5kA=;
        b=SOBgl943LMohh2mBzvBQL5FZsoqKSLUyuJagR5Q0FOb237ogYiaOBQo2ldljwD3072
         biZAOi1iAThFUwRWWoj0LYrPGaszh8NW20tuJRRwdUpIAsc6ORHC9DHRYUd8JYkX01wn
         XSY9SvRdvpwIRMDm9z2ipUCfjeUABLkZDDZOStpYMORAjFDJmNQybigqMstgFnZrKgEE
         6pK0if2y9WyzL1anTx9KHm446enEJu2vutA3+b7fypajdSFOkyjQXkUuQsXUYA//TgwL
         N4cQmgssN4rmxZL3zn9xtJhAsjNY39iM9fBskLSMGicz/li/sx6dafCcubdvp90v0Hti
         92AQ==
X-Gm-Message-State: AB4q+uEGgtbsmgFfiMXfV4pqyAfbirZlbN2BH6bqIz3oMYj2pjjUDLde
	8IVzS3e3ssor2Hl/4IJfP+b02/XcWwlBmdstrSj+wy7OAMvTTzl2hImf21s+yF3l
X-Gm-Gg: AZFdTZfCHMW7kJGBcoTvU8uZ/9gVEzOGAHrkStOm8KbdGbgUL4Kke+wcRisMC5LhGGA
	H6gfLWw93flqTWaUBkGp//TQKADuzhoK8eIfW2NUG96MCMvNu+e5puDSxDM9MLaaO67xYBFiT8L
	k/BXGQLko0hFKHtdsmWZZUHEE4uHK0XhnoYO7zUrcEP6xm95LzkCUm+4+knLl3a+KBOSs6XMtkB
	t3bjsVNoy6UZXaRBN4o98SP+bQyyiO1WrrMA9cUqRn7DMUDYnBvGXZwOvAUQlmMTXrGih7ZxHSh
	WK7+2SAriDc4BbUuzmJ25hVl8PFw8zLZsNC+qRgOfVGIR5WD0gXA75Hdb92Ez2vPN+3Ct+9eCpJ
	/XdobECJifzWcmOOLj2Bs6eMhc64ZYUbVkMhZIOSlnxak0l4JqJ63W69z5fNsnDJZmldeWLrqmp
	DR4qoX1PwHfE4kOWDVG0LgogBx2jNyUFWyC+p5TZ8yNEqOM6QGSRxfLqpHKP4B29B9onGap7586
	u85jBh/T+EJCcVrt/X+lRMZp5at5Lw+Ryyal7eoEkk6ZF10tUSQaFYelDc81alC/IlwflP0juhq
	aMit8DIxdAzntAlQYagiE7T7WlbgAIhERdjC90g3SbsNZMeOB29u8clpEtBni9o6adqy9Hbrh2P
	qtIM3aoCg7JaCxgUVU1U2lj/upI2h2uoFhOeEj6P5AH9uJcer9s3ehGE=
X-Received: by 2002:a05:6102:1483:b0:7cc:9f01:1378 with SMTP id ada2fe7eead31-7db72d78095mr2797064137.1.1797005899225;
        Fri, 11 Dec 2026 08:18:19 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.18
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:18 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 33/39] doc/functional-bap: Document broadcast restart test case
Date: Fri, 11 Dec 2026 11:17:37 -0500
Message-ID: <20261211161743.4125097-34-luiz.dentz@gmail.com>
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

Describe a broadcast sink synchronizing again once bluetoothd of the
source is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 9d522bc7bc56..30c331c0ff4a 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -682,6 +682,39 @@ test_bap_broadcast_ac13_transport_acquire
 	Unlike the true wireless pair below, where each sink syncs to the
 	BIS of its own channel, a single sink syncs to both BIS of the BIG.
 
+test_bap_broadcast_restart
+--------------------------
+
+:Setup: As above, with ``client/scripts/broadcast-source.bt``, or
+	with ``client/scripts/broadcast-source-ac13.bt``, whose two BIS
+	the sink creates a transport for.
+
+:Steps:
+	1. Sink: ``transport.select <transport>`` on the transport of the
+	   first BIS only, answering the broadcast code, as in
+	   test_bap_broadcast_transport_acquire.
+	2. Restart `bluetoothd` on the source, as ``systemctl restart
+	   bluetooth`` would: stop it and start it again with the same
+	   configuration and state directory.
+	3. Source: start `bluetoothctl` again with the script, which
+	   broadcasts again.
+	4. Sink: ``transport.select <transport>`` on the new transport of
+	   the first BIS, answering the broadcast code.
+
+:Expected:
+	1. ``Acquire successful`` and ``State: active``.
+	2. The sink loses the BIG and its transports are removed, including
+	   the one that was not selected.
+	3. ``Acquire successful`` on the source.
+	4. The sink, still scanning, synchronizes to the broadcast again:
+	   its transports are created, ``Acquire successful`` and
+	   ``State: active``.
+
+:Notes: Once every selected stream of the broadcast is gone with the
+	BIG, the sink drops the streams that were not selected and
+	synchronizes to the periodic advertising of the source again, as
+	when it first found it, and finds its BASE again once it comes back.
+
 TRUE WIRELESS BROADCAST
 =======================
 
-- 
2.56.1

