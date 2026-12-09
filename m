Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826946;
	b=5I4TJ4s4xLhgbpbM+0NhGVNdHPl1rto6jEiTwV7m+THQxbZPcEagpjb5DlmneyGjT5cY
	 eIpApIbd0hn7cnBSFywyubS0P20xIjvHxHMmYATsWXP3gmgD3K2xFdsXfnzUuS9f7NOk3
	 FQCP0LPjnhj+WTI2FNbSDh4Zpc/V/184so1pNScunq3DiFVjd68cmRXtsIJzhozNtOAA6
	 3jQZq+eev9sOuS0tXa/oSmX31dfhUZyxi16xGPCg0AljADuzeaodahKtoFOcrdsks6iOV
	 7uIMYaXR7IGKDrHtHSCSQR3E7YkmBpmIFjGzJILitBHkU0v58j1OS8gn5SptySbNMgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FYI34EpGsb638cY+DeNNfinjAU/wrKr4P9WZC0r/HHU=;
	b=gkzMPCcg6HCRKqvFRxRpDzEnwKy1V/v/agV0TvVY3EYzlcIYfchndtKA1dRMDMhVuf0C
	 MOYTR4xsade2ggRQey1x/rLAgyffhfb0wz5MpndDROwvtU9z7wY7sdJPKQCx8DVvbBUVh
	 na2I5SjCD7ywKtftgPjs4JAldqmlcpcT8PTBNpoobgLzIIG+HmXRV4h82P+kDwOrmSKZQ
	 qf/Qs8k6wYGQZawOB81FSbwKTS2hW7Dgl6r0RdIsBdKQ2sQAcFvI8maJfl68JHy9M0Znc
	 crShSBFQhqd8D/dsiFAs0H/wNU9ksAa8pi2ByDvfvIggNHb2nBX7xjDlVIK2nJQU+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=le8OwFzq;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE21606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFE21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=le8OwFzq
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so1668389eec.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 06:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826945; x=1797431745; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FYI34EpGsb638cY+DeNNfinjAU/wrKr4P9WZC0r/HHU=;
        b=le8OwFzqv8QZgP21t0ifIjLwjTFGfvPy4zy9ceWSxogMAN/ns5ZD4FfcXqMPtRxSa4
         YCNza5dkJ/shHuieT5oj7Ht/jVG6+fJbR7lwFib8BBpJ6WbBIyoSHjQlGzmXzYAnsuyV
         Rba1YnrgpCzpBj5j49Iv6RoXI346MAWbTmeMzYbK5cBTN8RHBwDoocJnYPyEr0iRMTAo
         +Plguh2LtU95zgjEUA4UfPiarkK3vg+00lWd9lSXG9SMQsyYBDJ2K+UYBhhwDFEgw7MR
         GtmrLXOgXw1qZNCVyIPYvkBaS5IX9+3KC2/egqekX4JMEfCNgQPBX23nZQ59QRGLe+x3
         +7kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826945; x=1797431745;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FYI34EpGsb638cY+DeNNfinjAU/wrKr4P9WZC0r/HHU=;
        b=YDIla/RAQ28iihi8wULjh/SxI2BFu0Gw6BP+KPKC3iu9F1WBnYqCRoxb2vH2ZVdAd8
         UWPznv71OFMMBCMtftic4BhfBiKF70zqlqFOisbPnEF1zGUBfVDMEyuAGznO7X/P8BjL
         E8Z296ElEkxrJVta6tUt3SeDZZj20xmyQrKHyG/gHeG8TFXQUndxjAfEvx2ERRJwr9fE
         ZyDJNejd1sQAXKrG/mE9xW/P7P0Jr3HlAc5GiBjsoXlBiLMDRlQuXen3ZeE0WemcZ/Yo
         3T481qAcl4Xe4M/NaP5I96ZmdEaalIG8BQauIlkKDjN82R0I4qg9oMfQaPAwGYc9gAUv
         gMZA==
X-Gm-Message-State: AB4q+uFom1KMIvQKjVdVG4xtuSpy10Ta1z3TUKdYDgxfZ5MidRiC0wbq
	36oPokeMSfdd0FI2uNjcAQtP41ChUb6FQqhWxIhOONUWs1zPgkmMgd2XB8KaFQ==
X-Gm-Gg: AZFdTZexJkmoffWpK9DrvGGBCj4pboYcziQWcN4bh1zTHrNYNWSagEJNe4W8Eqh1ydj
	CkgQ1O8bV0KTgOaoQpGdCQoAHB6gErDHdfJfgDw6P9aW5qG2aidUlah8k93GTvM5KSGLHHYX4tP
	7SYbUO4Y2tJpKenWSkkziBbwZNz4TBWNa9IggNbZiQS6jGpPWQhgRIZHsgIOXDhKOgFVTMSjEh3
	PmaanOq1Ds/aM3yKtmUIZ76JiJqZgDaEzr1YVoisVBZFlYrbJqx4JFQwluwwHdLQ8rAS7e8kt3i
	Y0Vv8PyTw2gGzdB4nb9278/31+R7a/N4wMAr48eLV9L0XvzTl7CBlBKKzsVDQFITdo/TXyHci5c
	lHRZptx7JzKakUK1WpoMGPTNZHwbFRyaNw/0lEG0eM00v4wWox947gg2lsKGYS9BU6H+o3/xRn0
	pVRxH135N7dqt4pSGtQNj/JDtjrXtp5hgMUNY/tCF3TdzFlQnRX7lI9t/kXBtrlQQArRZqkmMZc
	EoZU4s7rVJeUIFEULe2NCzta+AaydPrWr8KKxoCukVRcSBkeP/Zcsj2fHfJSOw=
X-Received: by 2002:a05:693c:26c3:b0:386:240c:19dd with SMTP id 5a478bee46e88-389bc32f03emr2593348eec.9.1796826944772;
        Wed, 09 Dec 2026 06:35:44 -0800 (PST)
Received: from [172.17.0.2] ([20.169.116.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm8330257eec.19.2026.12.09.06.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:35:44 -0800 (PST)
Message-ID: <6b196740.3c98296f.6ef86.e540@mx.google.com>
Date: Wed, 09 Dec 2026 06:35:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0699378145015278210=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, viennaoffh@gmail.com
Subject: RE: [v2] Bluetooth: RFCOMM: release session socket outside lock
In-Reply-To: <179680073266.8224.7607749741757073106@gmail.com>
References: <179680073266.8224.7607749741757073106@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0699378145015278210==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1236647/

---Test result---

Test Summary:
CheckPatch                    PASS      0.46 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.21 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      18.84 seconds
CheckAllWarning               PASS      21.35 seconds
CheckSparse                   PASS      23.60 seconds
BuildKernel32                 PASS      19.37 seconds
CheckKernelLLVM               PASS      19.53 seconds
TestRunnerSetup               PASS      428.80 seconds
TestRunner_rfcomm-tester      PASS      6.72 seconds
IncrementalBuild              PASS      17.78 seconds



https://github.com/bluez/bluetooth-next/pull/1322

---
Regards,
Linux Bluetooth


--===============0699378145015278210==--
