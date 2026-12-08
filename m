Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749017;
	b=ukTjowRyzomb36TFSiVod9HeNVpDMRgjg1dXdb8ZCtfGje61cJ4Pe0Qv7/6ameQHZ8rf
	 sIzQLGe18s5l5/kdOonuG4MGMbmX8MBitKtLgpqm5M3fyLjk+qqXO7l4mK53YBLqnkxmC
	 Qz5Rc05nViWhSEF508RkCMC6tY6otPARpd+U4fJUhM24fPy1DN3kLQDL+Do3khIIAZdKb
	 kEdRj+wN4dVDOiLg+fTTqckpU+e/7XO3YvQ2Yn1d1PdFIH8N6WY1Y5iFifW5sg8vtXyE7
	 sBFJ2YNzKpU6SB6APMdeEGXWMN4fDl4jfIdqaG+MLHj3UcekrJH/+0QtWfSTbitbavA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=QXp/6MO+Pg7Fa7Mg9YoMLB0oRQw2Kwp2ZkP72RZ4Erg=;
	b=NDj68TOWY0n3hTpndZ/pWItAb+s5ziSO1evu3+8nzRvYPwOvybAci38FVEr8qk0WNzHU
	 3ZRCKVZINvliSc7vw7B7uzPxCuzfezYSosV4dMUtBQLNKQRFqe8NFx/J9deW4mkUNhFBn
	 PXf0yXMYh6bFdX9jZAqz3jzhDct17PJ2jgvYrKN3+3c7i9NB8RAoTSC/ikXs9mPNtoDpK
	 cZ2NmeoDMDyHAd/KrnG+RAVFr5Ua8K5j+YGyr351IyDfeMSl1Agnn9dkCdOQfnNL+AJFD
	 S8D+I+jBQq3RKOuuHSrGQlD/FcCbsWJpbyVHQO/5TDr1ftDhitZaWAxH239ynJqRyuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRUCGu6m;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E309D606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E309D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRUCGu6m
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-53ec92375d2so2249196b6e.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749016; x=1797353816; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QXp/6MO+Pg7Fa7Mg9YoMLB0oRQw2Kwp2ZkP72RZ4Erg=;
        b=FRUCGu6mfcPdvg72oChPDOines83Nr2XMnS1JOAl8PP5vGZIETpBXWQbLh04Y9hyqz
         HI/LyrTy5qSXUqMESjRtXxJ1++FkABZV/UzOjb471DdjmpDvSujy97pys+vIb0GTJBji
         4thyJREHAJwLfCR0lKM6EKtUyvB9Mk13gWQvZZCSNm5uDF15Id/AmVIPd2jKSutdcPzD
         0m0WhzwuiGzNSim6ArWRrm8t1XGZxHrhXJenlFzQSz6KBUgVgtz02WjxU5FRQRpVQgPb
         ZR6vnFPb7mhFce5ZdOwh4thKdhaTUcqq3dPpmOPkrdHPmVTPOW7XkWEDTt34K9biOtl1
         4Qfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749016; x=1797353816;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QXp/6MO+Pg7Fa7Mg9YoMLB0oRQw2Kwp2ZkP72RZ4Erg=;
        b=VTfo5ha9QKto//Za/TlLnlq1FN1+NTMRoIJncvjyc+xeGr/VEV6skRTeyKZiqZQzGZ
         ut/QFgryPM8fhPBHbuQ2zSDNk3zDhZBD+uuUmuiOMP23F8Q3mWVPEmtJ8+S02WxT9y1A
         9VnVAthomcgDoe4azkXvwWbN8k595Cllw0/u/Iwu+KHa3X/o071PdJO2oJ4ilsZWz999
         d6+66cE3X14j7ebRfyX7SqVBi7oMLP2dqESPMHs8E6qSGnxMQh+tl8SSMyRlnpaVStnJ
         1jovtIo2yeuLBiz9KNVsiCNYBKOfANNhpKZ+FW94SBf1jR2Bo9mFBvlGOAq7f97qB7xC
         7Qhg==
X-Gm-Message-State: APuU4Z/D6cXLOVdvqPz8e/dEKz9LswnRl/S1KkiOfTLN48tzJ4vahRW/
	v19iiJ8LTVB9lnK/qlmyDfFyvA9Bir5zX2wotRKzrDVg0qxeeiV3S6sDXXv+yw==
X-Gm-Gg: AZFdTZf3XFn4ReTH+uVWPDqBbOJS6PKnHcWaMzeNkKtDaRUEO2iKD1Md/qNgGfAhMWY
	Dj51PrC1zdbRhmzojmBNWxQRUk7NN7+sUSMq2eXIJBXvwPIX5jH45gE99cR+De356GZhV+sMcPw
	tOQqZP+wgg1Dd4/mcAqswUfbHDsCElbGo5O0uU1RJjaJxHpt0bifvIzn8xp5XR8iECnHHVN6IdK
	wbOHxmaT3SopC8mabXPZXmGbEo/eb2A2I7d4ECbrRujRVQyLC9s+8B88OQbIEXyd8sSd7gw4cSb
	20E38wLcSE//9gqQy9Wo0QGIBG6px5GRfZIyPDJFvOpuE3XmZ35sJsZ5lTlvzoHeyxL7xDYz05W
	Y/Pe7NgkQIVkQktkVcpOm12ER3/uZV1RyOMybrkZch8oJdM9CjufLUV85ySe1l1KS+n0M74OOBk
	rwfcurV5N5hUtJti1qZFqB37x8OrcsNJaWegguzxImXINLEVqavS/Cp8M5dwhG1Hhh/MVppYrol
	qkrfulOM3ed4MvEXfYsqczlyJuqC6zNrXsYTW0ZQDYYGjlA0ZdfQQoEeBXO5Nnc7A==
X-Received: by 2002:a05:6808:3094:b0:57f:e08:1e2c with SMTP id 5614622812f47-57f205c480cmr13967018b6e.12.1796749015805;
        Tue, 08 Dec 2026 08:56:55 -0800 (PST)
Received: from [172.17.0.2] ([132.196.95.178])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm9570567b6e.14.2026.12.08.08.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:56:55 -0800 (PST)
Message-ID: <6b1836d7.321a4155.35e050.867a@mx.google.com>
Date: Tue, 08 Dec 2026 08:56:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4330770595187873566=="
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
To: linux-bluetooth@vger.kernel.org, islituo@gmail.com
Subject: RE: Bluetooth: hci_bcm: fix NULL pointer dereference in bcm_set_baudrate()
In-Reply-To: <20261208095219.613050-1-islituo@gmail.com>
References: <20261208095219.613050-1-islituo@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4330770595187873566==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235475/

---Test result---

Test Summary:
CheckPatch                    PASS      0.54 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      20.43 seconds
CheckAllWarning               PASS      23.90 seconds
CheckSparse                   PASS      25.81 seconds
BuildKernel32                 PASS      20.78 seconds
CheckKernelLLVM               PASS      21.40 seconds
TestRunnerSetup               PASS      466.25 seconds
IncrementalBuild              PASS      18.35 seconds



https://github.com/bluez/bluetooth-next/pull/1312

---
Regards,
Linux Bluetooth


--===============4330770595187873566==--
