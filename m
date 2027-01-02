Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893972;
	b=q0DwYQNKzVJAioi55SuY7OelZadhdyoXLKnMsKXmnYMLjigLG7IXpuNk+Jdbrua7ZpaY
	 ZMEoTl0T4XTQM1W+SEBsdy6HumD/vplIgfL39d5kmZ88/9yd4QOx2PQq7+pUh0xLTM+2C
	 2ByqsuNSXBJgoT66ZJeUfjqTb0bLWZrUgTEiTfUQ7AqAGBUNQuGhddcC9+xPZcmPkkZFl
	 XGy/zRDr3CRAqQIckiUQkD818vjkhf1wTdMdk8ltARNSlFFPp0j4vQ9swKi9HUxkxUHJV
	 RmeObB5nMVPRrBgi3rDUiz8bPKcRP/1+BsA5sRR5SxyakdYx4vyTOCxK0Jxo0N0YY3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=SnHTvcPiNt0KFaM9V1ZI1lyqefrYxN+lodmT6SBFDNs=;
	b=erCx9rWOjwqBGLw/rkGnaKN1gFvTResWBIY68TDwW93dl62dAUON7dO0ONd7mjbDDmuD
	 TayWidE3ZWmwoUfte2EyFflfChhWQVWP5POdCnkrTPFNLf1AvWlSv6Z0R+eGKFGGrzSgK
	 dIT/gq3+1Crjq9vtl07I5shYNNnUdNAqR6eVoLS0k7vbmdlHtQJVngtQPnmReepZbKyef
	 UnB9Tz8oEDLqES3S0ehWul8zgL8VwXKMTxRWrfLk9+mdeC7C1HiGAuHGiNpShrJwFolmb
	 AX67IEo2Ys4SJpSboy3MeaBoLb9RairAGB169MjovlxzfNQeV5y46Ue6YLlVVaF4hag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoLqtPR+;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F6A606A31F
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 12:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QoLqtPR+
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso17824960eec.0
        for <linux-bluetooth@vger.kernel.org>; Sat, 02 Jan 2027 04:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798893971; x=1799498771; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SnHTvcPiNt0KFaM9V1ZI1lyqefrYxN+lodmT6SBFDNs=;
        b=QoLqtPR+xSlpv5whhrq7K+8gLO1es0exwQTyHSfZUVWSXp05Rn7MA/KgQbRxgePeUu
         kjS+CEWQKhSg47+KnXMCf3UB2MyJKh8RQaFnwwjbyCk4ewNde+/38L+FSsVZZEpwNMTh
         YyvZWmlzhvtPEDsRv2ZYL/19UH0ZkpzAj8J3fvResNuklGXHK4YUOcAYdv93nOQ/Ty4L
         jJI8ch5fU2vwMI5DPLNT75h5pSyiH6AqIZ56zAjhEixKWuihYi+VSyDVJR7SA7qi1m40
         fttyxstug8FpOq+LpuUFORG6DRdBxqBxDQUj1RcbVKVakCwXvLAiVJ/fzMH25pyolTNg
         yHpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798893971; x=1799498771;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SnHTvcPiNt0KFaM9V1ZI1lyqefrYxN+lodmT6SBFDNs=;
        b=a7YE2Lw4eQI/bA0JKR3gv5MJtizLWmpdxCSpnBUbxWf78T/ILf+GCQrNLrufboh5H/
         XeFhly8x7i4HvKSYqEPbCaS6ZF0UngbIzDpMAM7ctDACbD/nHc1t/jhRjUwIvz91mUw7
         ErqCpVC3yj/P8d4p3ZEvCa68xleQh+E/Fa9LutjjM0VAeMyXU8/DmNF5yEiDQBiVaCXt
         iuIPgtIqB8eIS11PZALLtBg428AG5uD++eY/HeaAIhoQW2gDG/mNH/Z4IqRCQoW3lMc2
         oukajhFFMPi8NUnPqCezaWeYHkO/mkC3QjChdpoiFCMBHv245OAWphYZUYkn4P7NVrGq
         v2aQ==
X-Gm-Message-State: AB4q+uFHO4VWcB/wDv6CQW0AqhUzd7Kzmo8fnDosTd3trC1ng1Pa27QA
	AWczNTdvh+3vtc4O3duvjp+4FBNNMfR/wchaplRp7g9QaWIvGNlC1Pq2+FrlMw==
X-Gm-Gg: AZFdTZcV8EtxtWunKe3JzPKHtoUFiIulm6Rd4Yb4vzHonuaa1JcuvoH/JuR54eB0QyZ
	jNj+afhuwVVyjctFWSLF5pjDn0/d/LqbHKGoOHf/BESpyx7o53N4p3OFlCVbjXSrHerNHf11yPI
	AUJ6OQ+GHzFqOugs84TcrFeHnQ/2vvJz7v87LaJ8ymrRyHIZH8DSN3vZhDT3QmTLmTKjVPx9n3U
	kXV1uI6vigwO42w7Lgor+S3emWYX7NfC3CBRJWJyyocHTobfINpog2GLv2ph772PXrwRb4DuefB
	Xg4DOME3XTKyKvWmxG9V4UaUl02HxHnwzqrLXQAxFKPgM8eJcprTRRidRUQFjsLtZV1IAAFICM4
	TilogqFkf3XWW/72LwJO9HOe0OhJUtlx6q+cKwZGuKfAlOPRo1zqmRpGBO0gYqEvWfqiRkJZYY6
	4fZ0VteXLdFQ+0Gx63tqnO7ht2g57PFhNe8RIEuWb3JDoVU/C9FByePCIdOxZAo2gBDID5MsPBw
	1lybig6fnpEQucu0LeqK4cJYGjP5Uuv5UxG/yKmaVvpJZ/w65lWmMOjbKqaHIGk2xu7QuEfGWRG
	cnoTLeUMeg==
X-Received: by 2002:a05:7300:2302:b0:38a:9ce4:6aa with SMTP id 5a478bee46e88-38b278af0c0mr49268473eec.32.1798893971344;
        Sat, 02 Jan 2027 04:46:11 -0800 (PST)
Received: from [172.17.0.2] ([52.160.138.64])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm77473119eec.21.2027.01.02.04.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:46:10 -0800 (PST)
Message-ID: <6b38f192.32522e37.a9a05.3c89@mx.google.com>
Date: Sat, 02 Jan 2027 04:46:10 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4361434221888354488=="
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
To: linux-bluetooth@vger.kernel.org, mail@alanhan.org
Subject: RE: [BlueZ] monitor: Fix SMP pairing fields over BR/EDR
In-Reply-To: <010001a2d4f256a0-a923070c-3506-4684-be2c-e6d5936db80a-000000@email.amazonses.com>
References: <010001a2d4f256a0-a923070c-3506-4684-be2c-e6d5936db80a-000000@email.amazonses.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4361434221888354488==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258733/

---Test result---

Test Summary:
CheckPatch                    PASS      0.31 seconds
GitLint                       PASS      0.20 seconds
BuildEll                      PASS      17.33 seconds
BluezMake                     PASS      264.32 seconds
MakeCheck                     PASS      0.88 seconds
MakeDistcheck                 PASS      130.69 seconds
CheckValgrind                 PASS      137.59 seconds
CheckSmatch                   PASS      243.12 seconds
bluezmakeextell               PASS      88.61 seconds
TestFunctional                FAIL      1761.31 seconds
IncrementalBuild              PASS      271.51 seconds
ScanBuild                     PASS      964.74 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts20-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed


https://github.com/bluez/bluez/pull/3131

---
Regards,
Linux Bluetooth


--===============4361434221888354488==--
