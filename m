Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573934;
	b=SNjwUVrtGyuBHbHYE2c3BVkSZg60KdXxHxvMoyX5oCfz68doQKlLRsc6UjkBEVnyhZqM
	 ucMSQOWmCSCPKaUWluq6bRBSEC7aAF3E390kmUrXZEXV4FnTcx7Nz6bM6NNKgcsIbSg3J
	 Tu1Ccm956g4ne4sIBJCqWR5LiO6oIkbEP6khRvwZ3cBa8+ROwNG2DZskGPbFSFk8kwekD
	 CSEJx9xD42I00QNnl8/7rjbgBVTIQSdOrlyfoIu0pcmuxekpBVRAyXtAxw5aVrwMIRZHU
	 lK5obkKk9j5+xDZIw4PO0XkWAsiV8+JeQrosIGeocEnITOUy94zt3DCDJ/VuuVXbuoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=B0yveQB+Ch5HYfpeBx05LhF4sMquC3mP559LhU5sHaw=;
	b=n3KwjQ0HLDRU4j6XgR6HZVGPoeX25t/Vhnoyykr9TYe3y05lzvBWysVaQUG352b06cDU
	 Zh634xPHDlXJ778KFpaOlW9rkUud93dFrtMfy5RrwWealUnkNCHq63/IrDbKwDIpe18/K
	 QpPm+cvTAeJYY47jLj0fqWwROtpxC38ni7RcyBE2C37AJSsd/e9+7KXyCSLEE/6agOELG
	 G39qFeDRs0GkqKq2chzViXYKrZnjqs23EgxcKGpd3RXjfi2ku9tPW8GXx/ubVJ4QSZgmZ
	 /1MSZnDae8fZLCU788NFE1GV91B0MTlhQJRWQlgcmvfIYhfpB4QjEHaQtz+LPcWvtZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q45fyLoa;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540D7606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q45fyLoa
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4932b13c4ccso4032945fac.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 11:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573933; x=1799178733; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=B0yveQB+Ch5HYfpeBx05LhF4sMquC3mP559LhU5sHaw=;
        b=q45fyLoa71o1hKT3BPHU/MoBzwxX4CgCT3gDMlel/IapVB46zHibK9lmFRM5PBCgF4
         kWgG20ekAjKV27qEH+ghXvIHBf12BkDi8IB+Y0J77v1PYSZIo7qJMJRJg8IkkBvVtYAd
         onU/dImvP1sgai+qRwOsjBOPYL0Wfo8vV66pMQ+/9pN89/f/Oe+VVmAITE1Y6P7FoAPy
         L7hDbUA6GDRMdUxP39uW1zZY/APllMm4kr+iG0kpWXZ195cAx1ctqjCTcrnU1Lnapwap
         e/yrJUCybR8f38Y90u5QPfMU8QT878m8HxaqsannnXNhk8fy2zwY78iD5g88ACN1mA4B
         XMNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573933; x=1799178733;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=B0yveQB+Ch5HYfpeBx05LhF4sMquC3mP559LhU5sHaw=;
        b=eU6tFRZe/EMXbcuZx0z3jvpfWf+HHHEM8AKm5rA1StIgGPO9EUy72IlJngNNnBjiJk
         WhDippijLa/VI47wL1qyietaqceLCN8YPR/oGDmNvOecuSuqeH6MwWYsHiF4ng2L/1kV
         Ck1XhgOWRNgtewWP1JK/fHWhRlWZmpkz2wymbcp8eppLVoc0YoOuZLQVuSkN1uAs0PaL
         Cfmz3np9SP/4NKURnvVpN2N8QXv7MYyuaCbIWl3PgszV1UN0ul8i68eHRbui98rY2DIW
         Sw2OWp5H/EDCT+n6ZH3v9ytJyMCFqaG8h5Tt5IO4ANsqHBL4R0qq5bnGTely3w7p8j16
         tspg==
X-Gm-Message-State: AB4q+uGilUKl76Y8JXwtlBB2LyYE4ASn1LqBAuriU2CqHf3U/h3tVUon
	LBZYDhLkBHvnp7gXGYYS0Mz5Q0wjLQ9wJspc3QytdFXZ13WgGnye2fA+fE4blA==
X-Gm-Gg: AZFdTZd8L4ZCQrPs7n+eB/JaeKzUb0Ed/ahWDilogF1zi/qu1bH5e0CLtmrAdAqPQ3Q
	NyBPuGlLCGnbp4frHQk7+4foR4f2RCP9oKzH/zJ5nfeFuTI74xOO/7t4262gerctAesG4NRyzgc
	Oxigqov/r6N+cs0h8a9BPNR30qCd172SGOSvtb9Q63e8knlfsTJbhQO4lwrEic+k04CsERUJoVH
	kUc1Nal2tpfOKTRAoYV5hcg/aXKJcUvJXZusX4AD/cJ6El3liMPv116UP0gHP5Zsi+cdRiJMfYm
	vAqaJ+wtNYmd8t3X3Ooq64tN8udTF+AmxgHmKoV8d7SWMe2IesP3x+028UIM76G7Gj7eTBk2+50
	KQWGyp0aF9clA82hHPvhYoRBm/YMezPcWCGBaVEcWiHpYT+sRWPC7KSf5U43qMJehZ2lv/a7B/K
	3SP5/akYg7JGMJYQs6PdmUoJ18Z4Pt216pKGfOkE/A/gn/NdA7VGo0oRMjzQnO6ouFj+VFkcKwY
	+YGye8EvXQI9wz/iORsoTUshT0NaP+RpLQEmXBSETmwtTNUlPkoNjx8XdDsB4jXsYthWqDt2j92
	ZjKwmg==
X-Received: by 2002:a05:6808:c125:b0:57e:b862:3857 with SMTP id 5614622812f47-589a2d3b9b6mr19949130b6e.24.1798573933203;
        Tue, 29 Dec 2026 11:52:13 -0800 (PST)
Received: from [172.17.0.2] ([20.64.107.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58a0a911330sm17865744b6e.12.2026.12.29.11.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:52:12 -0800 (PST)
Message-ID: <6b340f6c.470e910a.126e91.9f77@mx.google.com>
Date: Tue, 29 Dec 2026 11:52:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7732779105216687054=="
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
To: linux-bluetooth@vger.kernel.org, bluez@jarrah.ca
Subject: RE: Fix characteristic discovery on Roland BLE-MIDI keyboards
In-Reply-To: <010001a2c2d8f78a-a207a61f-d4f6-49f0-b5cd-6f92b177644b-000000@email.amazonses.com>
References: <010001a2c2d8f78a-a207a61f-d4f6-49f0-b5cd-6f92b177644b-000000@email.amazonses.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7732779105216687054==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256359/

---Test result---

Test Summary:
CheckPatch                    PASS      0.77 seconds
GitLint                       PASS      0.51 seconds
BuildEll                      PASS      13.36 seconds
BluezMake                     PASS      183.28 seconds
MakeCheck                     PASS      13.09 seconds
MakeDistcheck                 PASS      103.73 seconds
CheckValgrind                 PASS      237.92 seconds
CheckSmatch                   PASS      189.38 seconds
bluezmakeextell               PASS      66.54 seconds
TestFunctional                PASS      1464.24 seconds
IncrementalBuild              PASS      202.95 seconds
ScanBuild                     PASS      629.37 seconds



https://github.com/bluez/bluez/pull/3115

---
Regards,
Linux Bluetooth


--===============7732779105216687054==--
