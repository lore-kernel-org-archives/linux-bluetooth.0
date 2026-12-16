Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436466;
	b=v6pPnWZmk8ip6yamsoXJf6Btebs4m9H52W7ACealsSonnpP7GAL3ERVDO10J2NGJ1Hrd
	 DG3UxtuKlwuHr0dO/jg0YcuyLv4InjoYlhre6NnAfusgqMSHrM/fPTGt3RLPIKH/kAP6O
	 UTtFUvtuCBojdG6czIfH0tX2BMOLltwiTR17axnX4nvugFhPU27iU/8EQhfenQY1dlDT0
	 PovoQCV78fS7gdYVv98gmEtZHS6bSwQe+47J8Jyk+mLS6nT3WtFMmmpVH5euseVF9kAKy
	 JqWqentKXmlQ19hnyVUkdwf/VC5lPg9SK2qM1FHMcVPxwavbsleCj4gInAzas2wx0jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HIStQ/rBQ5WAjeafhkKdm1MIFFurauTEvYE9ierSgVY=;
	b=Z/Ii5WjNg1OO2HziX8l8zqw59+1lmfrr9vCo/fDo0VkWjN65Mhi3myulDjcExsGHAExx
	 fo4OIfgr2CnE3RULOCI2Iun2bl1ICcH5GV/+mR3h3brOAg8SlnMhHYfrThdZEatX6WLDG
	 eywrlODiDI9uGBgN1HI/xyhvlR9y+iFahgZt3u2Xlhk2KSMtYFTPp+KN2PKxQkkjVkCqB
	 B+i3MJoXAlQhkpGdUi1vsxhvtIMcjjJRM/dyCfTW9DlX62mlDT7JkG2TYkH+a3LiPkyPI
	 0lcbi+pmvRpn+6vXfGEDd9OfpO4XMRcNgSimCZSR9OPpDZSoQhsshPxdLbTMyV/LnIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ3kB6H6;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C757606A32C
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C757606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aJ3kB6H6
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so626691241.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436465; x=1798041265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HIStQ/rBQ5WAjeafhkKdm1MIFFurauTEvYE9ierSgVY=;
        b=aJ3kB6H6a+agcpZxIZvCT2gPw8QQYUVMSPZfOEmYaTApzRNZr7MoY+gpDYzA49Awz0
         QKZUVw0wuyo9QuNoIDZGI4DbJtVTkcXREe9/5DX5FBxVvZXE5URcHzNo+kFIRX6o9i0S
         6GGSRoclPokMjvY8YjtFIn7Y5z1bmVCeitzqsDbpvK7/YY990ZUkP88VIACbYhMgij/7
         Z0D5YE/5fFnHLnU4D64KgvDEJOHadD2/L1WKtyeiyN4pT0UaSdhb0WmM7UtEK2G9442Z
         39h7X6DdiloYNoUVXWyoXlAl3Uyrs3cuucs3qKWbbkxwvCJXw+zjDzh4D4Am6Un5p4HW
         aSGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436465; x=1798041265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HIStQ/rBQ5WAjeafhkKdm1MIFFurauTEvYE9ierSgVY=;
        b=wwWMmdaerxUcNSIyYtogpVhvhDyalqAX4/Hzt/8zWGyH6hMaoadRDSEf5bKMk1gLwJ
         Y07DmeCQJ/g7x43EtEbV9/I78e8i9iBLwydhsvdpPhgTdNimHdn5V2Oh8tpO5KBlsRgc
         QiHrdc5IDCOCA1ksSO63mui8wfm6KLEN6rDr5TAnT37D+mxk2zzBFnLsw8BMmZ7ZG8OS
         cQyd5+PDE9HoD/0jMwbM7hmJXiO4gi1cgcaAyMlvWiwRVN2Fyz6NZTIgOrM08XhBww2K
         XZhMFisOSC7NZkBTPTiXKa6JyUeOGKizR+oURa4AAQ2vyhicKK3iApjYJId1XznRwXSE
         pVFg==
X-Gm-Message-State: AB4q+uFtb6HFOK44LTrZK+vetMtKKGwtyxtrC4R6M0EmPB9rjZwkr75n
	Wso9wihK9nAzkZTen/pyKLO8Fe3X1xsWz428enCIGdsGSozaC7P5nloIXj5TLGAF
X-Gm-Gg: AZFdTZdOwQzHfMENXFqNAaDAh7heWo0OnX0Uigdx60brFQ9ctKCzl+Eeq6IByhI1Lj0
	5793yfbsRs13k0YifoeEkxYcIQVZiHIeo2ZdblN4j3QejQCvULBjx/1vqJarDeNnJdBY5VUEJoT
	PuLVAklD30iTSa1apegFjTghUnUwmL7yHFyMd/Q+/wNkGGYV6//p0JoIf6Y3sfTbnb8o7EbUt47
	4OX2MQRfjzPY1eICTVxtDwiUH0vgRT2weqIKrj5H5x2YtC6MnRxaeNfB1d69Ril1DFPOydR8qUf
	x6HbFVTvbvAqj6SiKDlgU2HzIr5TKqaFyyeAnAtUwhLR2yvy6+zHu15oAroiyxmI49+hVoxjoi2
	/u589ygfXoDqIWcYEAaUl4GHnb6fAcmyAHOe+S7KgTvO0vqYSF7yJLJiuqxEEu8qctwEhMcgfS+
	7dSc17ZWUyJNaWDVFMyvYEnS7nN4nHe734BOXWXvhRYgikq6npLq7O0iTq3TtYKtQrz/idpaoFa
	NrEqDAg7puTvibeFiwCEZPpQ5y604gk4iqBrLOcqdbFQzT5U//bZRYP3Ttk7WtbBKNx/pazOeRq
	gAbzqLxJsj3BYZ2Ej4WMM6TbWEFMREbCmHJY0LdgYPjxZNN/fPkpwrLxlZWkpkLYkCk6odPellD
	Cp7o74iHA6Z00YT4pT0GNhFY4m5VUjVDwtGG8YieJb/qd/pMH9twAfA8K5etj6X5Ukjo04Q85Zv
	q9
X-Received: by 2002:a05:6102:419f:b0:7c5:4da3:aefb with SMTP id ada2fe7eead31-7dbd25ac350mr895596137.34.1797436464930;
        Wed, 16 Dec 2026 07:54:24 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 02/15] doc/functional-hog: Document mouse reports during inquiry
Date: Wed, 16 Dec 2026 10:54:00 -0500
Message-ID: <20261216155413.91596-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

Describe how to verify mouse notifications over LE while the host
inquires for a BR/EDR device.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-hog.rst | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 6697a22f4e17..1ec82c1887c2 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -271,6 +271,25 @@ test_hog_discovery
 	the connection to the HID device being dropped or its reports
 	lost.
 
+test_hog_mouse_inquiry
+----------------------
+
+:Setup: As for test_hog_mouse, with host0 in dual mode. A third host,
+	host2, runs `bluetoothd` with ``ControllerMode = bredr``.
+
+:Steps:
+	1. Pair the mouse and enable Report notifications as in
+	   test_hog_mouse.
+	2. On host2 start `bluetoothctl` with
+	   ``client/scripts/gap-discoverable.bt``.
+	3. On host0 run ``scan bredr``. Once host2 is found, send the
+	   reports of test_hog_mouse from host1.
+	4. On host0 run ``show``, ``scan off`` and ``info <host1 bdaddr>``.
+
+:Expected: host0 finds host2 and receives every mouse report in order.
+	``show`` still reports ``Discovering: yes``. After inquiry stops,
+	the mouse remains connected.
+
 test_hog_idle
 -------------
 
-- 
2.56.1

