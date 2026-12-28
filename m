Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798424686;
	b=WwaojB/QpxQ+HUZd6LCEpmTpLS3F/YJlN/EIx68mdg6uqGOiE1DyS2+Rry5rImipJu99
	 07F8DdGy5K5oo2ouRY8cqz2Mq98PoreC9okfVW2EEWVoxNL/HrMsLMvKgrcviJVky52bU
	 cAYbHjVbTIyywIDVz+/p6V/72M1WSvuZrFzA3Malwh3HIMVyr3lKZuW4aP2Wub8QXuOPg
	 7JoKlV1vwcpan5MPloEJnmbD/SenFt3d2O9ChT61Xyxih2cHobQkVyG8UuEumO56mdS1e
	 CZrB4sIjquVY6QIN9O5CX2qUO7c9smOKZdTEBL7wlUKKBJ92lp6hAwFy7u0qyvlJMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=FG1QZ9wWa7FDMVDzdSI3IHOiU3TuNfulssStkeLIs3w=;
	b=Af+osHfYni5GcSp7JgTkM+/xfF8PIHnIsNHooEWl60VKR1PH0MPszfw3gwDPCFQ0jAAU
	 SrdMWXrOJqso4paslyxCxtdylZUsyK0QFO3tPZGGLjVXY2XIWOJRWPDZEjSirukE/J6EG
	 OQ/kfJ8VuT2ew9Y1qVES1GvwAPGJmgLN2+auoFp1hCM/KDqm2BksnyBaUVtd2KtYyjssb
	 wY/uri7I5eJrNTNg50rWPC+ypk5wBOhs55y4Ct9bJ6k6reAv56N0cCGZNpM12N9vT1q6Z
	 YuaW/H65G4td96RKgNZbJa12hRenGWxI23MsI26QIzJn1RoVKNrXG/aS/kbw2+Lqsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEgY+e6P;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAB5606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 02:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEgY+e6P
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso1313182eec.0
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798424685; x=1799029485; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FG1QZ9wWa7FDMVDzdSI3IHOiU3TuNfulssStkeLIs3w=;
        b=IEgY+e6Pi9xKYfbsVyfd2bFJLwZrJbEXu7lnxyMHNdo4/uFJl1JxtPZ5plrj8o1mDv
         xKPuhIJGKF/bGHGjaR0NIg6/uIsNWwmAVyHXs696Y7zrOv3SaFS9+IFmZf2DBYgrMRjp
         W7P7jUWpVuK8BMWYZlkhEOC3Kn688oBaJ0TmJBFgczlxlGdQ8p77+jWkRTvFQtSHPEgt
         M5esacNNvWPZhKK5Pgf5PahDzK+rk/XShjYPnd6aSPd4Ou7ZCqkg+Dl2w6P3R1ZhhTfl
         HjygvyFKK+h8RwxPMGqbb54d2+uNBnP/2DDfaXLgrpvgvPuk3SyuHeFTtfztJJ/1VLtM
         9nug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798424685; x=1799029485;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FG1QZ9wWa7FDMVDzdSI3IHOiU3TuNfulssStkeLIs3w=;
        b=bL/2aLhiPPNvUd4dM879qjkkMxsep/wsUqw1iOJ+nelR/QRDk9FmgAqrzEey+aVMCJ
         VWpjse9Y865a9hoNLreLWZ2Pvf930QWEz3o2wGFrfF6nQMrUCSsMHBXXyK8QUe4OlVWn
         EBRYklzTXNiv3hzsW+ahwNrOzE0btfgYdByx/FXnPOTixrEIpz35sG/U+nWLmY5QGIC1
         rKvME/wycd8s0beLTGT0qR2UkGFCz6XMRuTZy81JusMjhaL1WyMOcwvx2QIQZMHaJ9Ah
         4CLLwaluvt25OJ+kREbfBoOmlkoxp5XF2+9Dv74/59a+IMOp1ITyEgjpChdh5KBRCO+D
         +HLQ==
X-Gm-Message-State: AB4q+uHGLkxggfPuzkUOsrrQpLmkzJbZ+lwWhGGK2xe3Bwoq4j3gLMUL
	X7VmJbUNWC33TFl7Egdb35EJBhCaaObUUVAMm+XbPI/ew3SCRqsAYiC4itVO0w==
X-Gm-Gg: AZFdTZcp6nmcjDgTLXyAcSd9xH30GzW8P2BtWExC7JL2daHW1AcqX5RwtN4XNHaff7d
	BI+6CLiH/25GWLhaXCIT0tP8CyxLeLMtU1amTKxR8mZZRJA8kfLFvGlB8W6eYGxcyiB9j50O3t5
	k408AT61JSjjT5FU65RL/JT/4WGlGhXr5fFD8opCgXEFZxh2jPFiqxn3xKaXyIyYIN0ZIzjxY/L
	ksHeke7ajO6GLXAwA4/bqEfeJzhb6pagFYZZO69Am59ktzop1k0TOsK5vnzX5RPklBLIyeTdlPe
	Lzi4EUAEejd4WDyhhoLhtZcMQaMaO+dCTOQududcO8XSuKgPRYTvY4PQBkITGKXBuUqZWMWmYyq
	uSj7wivQW72gG64FyDwzoqAv1dduwvS1C1RtTUoXysuCxUm99TpI+xQmgKBJruX2t9v16tFmqF5
	DDLso0VIc7vxkBgtfSJ+6soXIjeWEJxaLGSK8sKE0cuRSDym0b5R+rzvyM+QvbsSBIizCsq6O7B
	FH3q72DaHHc+cu03UbRVdkbRJkWZtgOSKUmWt4sxtMLFS+z/PePsBvbMU3qOK5AYfjrAuwPVKVU
	gUa0KPor6Q==
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr25498367eec.23.1798424685169;
        Sun, 27 Dec 2026 18:24:45 -0800 (PST)
Received: from [172.17.0.2] ([52.153.130.149])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c078a3dsm25558027eec.26.2026.12.27.18.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 18:24:44 -0800 (PST)
Message-ID: <6b31c86c.9d88073c.1bb341.fc03@mx.google.com>
Date: Sun, 27 Dec 2026 18:24:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3753147381825270354=="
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
To: linux-bluetooth@vger.kernel.org, mattcabrices@gmail.com
Subject: RE: Bluetooth: L2CAP: Fix the reassembly of received frames
In-Reply-To: <20261227-bluetooth-l2cap-reassembly-v1-1-d57f96131c07@gmail.com>
References: <20261227-bluetooth-l2cap-reassembly-v1-1-d57f96131c07@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3753147381825270354==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254964/

---Test result---

Test Summary:
CheckPatch                    PASS      1.93 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.81 seconds
SubjectPrefix                 PASS      0.27 seconds
BuildKernel                   PASS      30.28 seconds
CheckAllWarning               PASS      34.30 seconds
CheckSparse                   PASS      38.17 seconds
BuildKernel32                 PASS      30.55 seconds
CheckKernelLLVM               PASS      32.50 seconds
TestRunnerSetup               PASS      740.23 seconds
TestRunner_l2cap-tester       PASS      15.26 seconds
IncrementalBuild              PASS      33.93 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[bluetooth-next,1/3] Bluetooth: L2CAP: Fix use-after-free when data arrives during disconnect

1: T1 Title exceeds max length (93>80): "[bluetooth-next,1/3] Bluetooth: L2CAP: Fix use-after-free when data arrives during disconnect"
[bluetooth-next,3/3] Bluetooth: L2CAP: Fix length of frames whose length field is split

1: T1 Title exceeds max length (87>80): "[bluetooth-next,3/3] Bluetooth: L2CAP: Fix length of frames whose length field is split"


https://github.com/bluez/bluetooth-next/pull/1458

---
Regards,
Linux Bluetooth


--===============3753147381825270354==--
