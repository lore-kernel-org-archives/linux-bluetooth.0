Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435392;
	b=vwmq9wUk2Z42x5LjX7Xqhx9MiNofMgM4bYuzyNyxBz7EQApx9RBG/hT5r3rVFBex9Fk9
	 CRbUjMHyCSm23QEPniS8kZX3HDoHT9Ba2FPRuFekiazv81OuEXfxFPqWNjDnjtLpdJTbd
	 7hLNFd2xrLjFELfslxzPv7Yhtlwc7osYeZQg2HIkBgX8ILenZjVB8Avk8NAJ+1nD3BpHy
	 V/FbODKAb4Xrx+l0IruiNx1r4pg3Uq3xDhU+Se7SPoV04cA2F437uvCiyylRY4HjJ/ui4
	 z7cjoVqgfXv66os0vvZ/UfCnIqD5KVyTW97Duyvlj665RhDW+YeaGUTOUmz0bKBwCRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FTomQnRm4+N3IY8m9+iUdp8mEK/tYLO9i1y8mn7YDfQ=;
	b=VWpBp01HbAJlvrRzm4wuvmmRD+3su4myLYx0h7iH7D9Cy5IAk4oq2OSMY0lcxJb/5tE9
	 TgElorUCiXtVAHE3OSQviAp7AL38tGmeGF3f4K1capyinK0dcdwuGKfbPMxHv6ospYDrz
	 iBeSOuyPfk8i7CA9Da/sip2FyKjOLtlbXH9KHY43F9z5YbqI2z8PqDCjJbqYcZlCwb6rP
	 sWL+767QfNkqpDvsKfAma4+W9UpAW7p5El0miQvbdGTuULh4EfJnlShccMQUGp7vnl140
	 wgNG0UVV4GMV68AXAkWhYbF7PKzaNEuMg3KQc2cVEpi0KF8JIwIuz0Uheakw1UBLZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cT9LwbY2;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30850606A331
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30850606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cT9LwbY2
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f01f296937so16257855ad.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435391; x=1798040191; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FTomQnRm4+N3IY8m9+iUdp8mEK/tYLO9i1y8mn7YDfQ=;
        b=cT9LwbY24qRqT1cZ9n6i70tuebvQ9GIu/RY1UnFkOJOg8RvqFldNu7m6SQTB75Kmt5
         wqp0q39hre97JeJ2pM9bmi8mhBDWrZNMzcl0mPuAPORBz77X9Ywh9zbBY9HJqLGLAXEx
         FEhEy3snJmcM2LJogdePyvrifbgKrhNws0QbmdWmBkaXBVOHEX1TJjo6WuF4V2RP58z2
         eLewaJy64reRogM4L81TymtISPzLfSHxHAQvNEJC8Zpbu82UC1YMa5/3UONIoBASCpcH
         ancVjcQoJr8wFZOejfEfxK9THC73ZdBwDX02jyAThZO8eBpMZeGLufxR4mZMbp3Olvnf
         dUvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435391; x=1798040191;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FTomQnRm4+N3IY8m9+iUdp8mEK/tYLO9i1y8mn7YDfQ=;
        b=HI9qfDNCPvViRAtdV//vy1bBlxJgEob0UDZojyHREiVjLQSn9qIHWcN3Onn4dZ9f3x
         q3V69yy7rciWLz37d9g/JOH7SMjZot4ILbn7Y+m9bRPHdOIi/XCDJQhO9avDQspmw0CM
         B8UOxeb7AVZ9wjI7p6DNIjOAw74o8Frjs6cg7CMki3zIYVeQYMYKve3Hc0MGC00H35uI
         pTB/1gYSH85uXGk2PcLEqDkpHLNt+5y8jm41sn5oKGWe2B0vuQjO+g0waKp8osxygafM
         re7/B881hzAKR2c90Vk3b2v4VINApwBHKVaLMMt4uPUMddO3TBX8BwrYGdGUmmVVgrMW
         LPjg==
X-Gm-Message-State: AB4q+uG9TL5VSgRVwc/xzIYVtgcxgeeatL+xq1qOXop2MgDkP4dISoXZ
	i3MfrFDf7O26CNxGbb0/7UPfEUetHR61svR3cUSkvlvHGZWpVU9IWruJ2iOePQ==
X-Gm-Gg: AZFdTZdw46XlfZ80/il5jvuUNpveqqwnx5YXFedBS7QLIKkCtIh8I27/JWHtOc5+ITv
	U1fgkkEi8MjWNC4D8i726Lf+rwXZab0x4sPsbkdf4czQwSiB0HBoYi/ioj5gSALBteG2H69BL6H
	V0ku1XgKNaB2cFepgdtkSsanvVIfUbrZkF1nWZfdpFiMrpa9LrA2aMdGlfmnQbE/faeDlAWarA/
	xAFx5b1fNpd/QBYM7bDaZtyM4845k+sd97VsfXeXYgyQEL6gWwX63jrqpPDKOql4TuYeS04/K3z
	JdZzE4nNhmv5a2og4vDkO/sZ6q2vxEEbw/bcJNsVsUvcdnreCNDlu9N0TsUdz5U0S3kdXbG35v/
	OGbDjit2T2p6C+Hn60K/6V/cZGDcFnOS75Fy8pxBmWLoZqN+33/uXbKyMRlNQiZ+9ter0EA6DFe
	EoIfjzRE2iCjAbaSNUIZ0VUeeV2lpsfQ/Aq+h2jjgm4TTUCNeqvgjBfKQACpQSgrY3Y+3jfTn7s
	JzndEkYfEneFLaBD1skA9x3CV+9t2ey7ZutgWkUTwdhFkxt1wHQnBKuBOA1YOZdxZBC5ly91Q7R
	VCj08SInojanv5x86zovA7RZVH9uQvU/wMS4gm8yRbcbPh2Z8okXuCag3pBXGDs=
X-Received: by 2002:a17:903:2a85:b0:2f0:4667:7e36 with SMTP id d9443c01a7336-2f51ff746b0mr30289055ad.23.1797435391392;
        Wed, 16 Dec 2026 07:36:31 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-137.us-west-2.compute.amazonaws.com. [3.42.157.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm51652035ad.13.2026.12.16.07.36.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:36:30 -0800 (PST)
Message-ID: <6b22affe.b5cfd7cf.1b5b5e.bdc3@mx.google.com>
Date: Wed, 16 Dec 2026 07:36:30 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1203098831038480372=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: [v26,1/4] Bluetooth: hci_sync: Wait for RX submissions on failed open
In-Reply-To: <20261216142226.12473-1-luiz.dentz@gmail.com>
References: <20261216142226.12473-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1203098831038480372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245583/

---Test result---

Test Summary:
CheckPatch                    PASS      3.45 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.58 seconds
SubjectPrefix                 PASS      0.16 seconds
BuildKernel                   PASS      20.03 seconds
CheckAllWarning               PASS      23.20 seconds
CheckSparse                   PASS      24.80 seconds
BuildKernel32                 PASS      20.74 seconds
CheckKernelLLVM               PASS      21.15 seconds
TestRunnerSetup               PASS      488.70 seconds
TestRunner_l2cap-tester       PASS      14.78 seconds
TestRunner_iso-tester         PASS      11.77 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        PASS      84.54 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.39 seconds
TestRunner_ioctl-tester       PASS      4.47 seconds
TestRunner_mesh-tester        PASS      4.39 seconds
TestRunner_smp-tester         PASS      4.30 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.33 seconds
IncrementalBuild              PASS      22.56 seconds



https://github.com/bluez/bluetooth-next/pull/1391

---
Regards,
Linux Bluetooth


--===============1203098831038480372==--
