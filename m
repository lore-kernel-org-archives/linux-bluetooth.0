Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820358;
	b=dfHWlzVC4ybg6J3fjruqSBNpdh69wj7yZgj3+4oqyZe70d5zy9NHK9EmKxL9RymUs8/p
	 4mtk60AUwtFGrSXShi9fT6N6Wodt/JH5GsF1X51fMXZ1YXmmYhmwE+RQ9CVSsXNuCNwKH
	 08x/vuNC+Gf8AvzDOxxS8KnbuI5rKWEvXe7VO0zgGwm6aeWCffm/HTtPNGj7IjT5GE9AA
	 gqTGUMGNNl3GG50RFO+kcABLrcNpknDbSdq+5B6Vco5848Suumh5iirpSW/Kg4w/dHqOh
	 VL2hiOBovdH3RT/soNYD9tFu+oiEZ50kmTrKJCQcSCxRGtwEeLEFsIdvoKgwI5xbshQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tOscDfU9SQOdS6OlPikpSO1NGdePwe636Ye9IyaHpSY=;
	b=kTDT9gNnJczmFXOCdD9FXUIRsGxDLfsX6OFxVAEPqmjZWlX2u30DObRmh1qKqy/zq5Oj
	 zQrhHUEk0od4Ob9QlhfTNxqcTrzgF7SNeuPveMDnWRXjacC5kumaNbXe3z3rHqaJn/gCY
	 FYAA1dea74t+TvoM0gdo4OegvDNHro2/gHEERbpKSSUDLR72je2o8VSQxUzoTr/CUZhnW
	 diauYezrX0Jk1qAlLEUfD7NwfdTfJ5LTKuZZqtv72I2WT+25aJCsZ/b90tUiBn39MV/Hi
	 C2/BHWQ8c3GOUlZMGAuLr7JYYXPIfwmeSaAPMVzzVpJ7pkMRQCetvTkgjzkzIjGbjFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhhR39zQ;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1CE606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 16:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E1CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YhhR39zQ
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5606ff21b94so137746551cf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 01 Jan 2027 08:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820356; x=1799425156; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tOscDfU9SQOdS6OlPikpSO1NGdePwe636Ye9IyaHpSY=;
        b=YhhR39zQxavq7JkTbJyyL6QfYIFIufJ+RDhitJDMpcoCbY7SMQ6A1SUZyWxqM7CoTS
         qVu+0IkfA/gTUaRH8Ypg3OApIpXaO/ft60CVO1cYm0HtHiKuAOF+hgAHRJZQx0tiguTX
         w0ZE6os6wXhlAll/qyxHNgkXxPr2V7ndzpWud+MBCOu03tZjxEDqxvwofIyJKzDHutnQ
         ysvYS5ZmynKjzyEZ/HzwvexARUrgaywkss0E0TPSm2hTPt7orMPP4CxneGF3kMcdoOYT
         j+lnwZuVIjjQ4sbFt23NXPN2m5O72JOAm1HUOupBO8LI7U1nBUrbVeZNPKf3yJOh5AY7
         cIRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820356; x=1799425156;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tOscDfU9SQOdS6OlPikpSO1NGdePwe636Ye9IyaHpSY=;
        b=Ut0vrcLeM6gWvNnJ8mWm5mW9kv8RVu00e7TVaO8IgqEPIFa2c1JeQbBOpHEOBUBx6N
         oNknkwCr5Pc79YXL7uyKU25YZDbtkbtZpu59wjagNTKOnZ9n2JHYdvCRrrimUcIQdHYz
         4Wek888vjR/9K1DJYroEwvrqBVzCrcP9JHiTdumgkWf2D3exM1jgH2/znJr8Q/RTVjvA
         +RNhdVs/2LRlDmdSZQSJ91DvRfc+WqaViYtfWNw+arq2uLf+zNENAc1PDyoRDV64XBWk
         C0N3T0g2ibHIDTmojlMHBXK92eumLdjQdei56ZW5tIzC5/AQWOTFqSlIBAwF8lanE0V/
         hs5Q==
X-Gm-Message-State: AB4q+uHhZOB6oNX0H/ZDuihH2p+PJzEPKT2JJEpPISiC+/KT26BO8KbL
	Oncpgb83GTjGoeWVzqsZXgbe//lVP1adSNr8lJ84TEDCyOq2k1bn9UwT/Q6YdQ==
X-Gm-Gg: AZFdTZedn4Ov3L4gE0FSWCFZVZg8afSUQExwhLPFD1kMaipZpLj7WrBlNbyMrGGiibv
	2/a8/XLjr8peqb/jwOs9q+hQ5f7UW98wBIKciLu1WVGNJrZc4mdbvwm2MKWjRDQ5QnkJz/4N2lB
	YY66FGNc5MoviO2yFXqJFd6J78PrHUYikXbroQWwJ6skhoJbNY+lVH8xVFv0KJ7R0bJHuPZrK1G
	yy9vhItKLida/5IA0SqBG1Ay0DIeBChmh8vakV/xMNzH1jeMNm4rxgOxqztkdrgzphnt9DaQTR2
	cFL4nOrJX4YtBSKLHgAAa6f04nejgy1rvZu1OCrhDrIE0YZvtNNa0uIJLNQW8lgjV5n4tyqQSUr
	pA3eqTgWWz13AwUPffEbenXRGtBA7HURVRT4ZhrZgLCcMoL+bejz2aw4FazajqQ5WLUTnisGUw6
	6W0Z8ua6uSdhTMDdpe/R+izv9NWJrsNmuhKMkCnPu00jh93woCEI9RCPxHdS0RXadwr5Z6kMQS6
	WeeALMwJlt1MkaBNaf3bnX42dp0mdREzv/qRMiW2zeGwpWnZLSD6+YuHU88PS2aLoXFKbbYiyQC
	JRuH2mc=
X-Received: by 2002:a05:6214:4018:b0:924:95c4:5a47 with SMTP id 6a1803df08f44-9249fe0a373mr579495106d6.10.1798820356579;
        Fri, 01 Jan 2027 08:19:16 -0800 (PST)
Received: from [172.17.0.2] ([51.8.146.152])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm331298036d6.14.2027.01.01.08.19.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:19:16 -0800 (PST)
Message-ID: <6b37d204.3b71e778.1f4818.0032@mx.google.com>
Date: Fri, 01 Jan 2027 08:19:16 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1723011091466622650=="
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
To: linux-bluetooth@vger.kernel.org, jacopolabardi@gmail.com
Subject: RE: Bluetooth: eSCO retry exhaustion and optional 12 ms setup
In-Reply-To: <20270101132340.340272-2-jacopolabardi@gmail.com>
References: <20270101132340.340272-2-jacopolabardi@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1723011091466622650==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1258371/

---Test result---

Test Summary:
CheckPatch                    PASS      1.89 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.61 seconds
SubjectPrefix                 PASS      0.23 seconds
BuildKernel                   PASS      23.63 seconds
CheckAllWarning               PASS      26.57 seconds
CheckSparse                   WARNING   28.78 seconds
BuildKernel32                 PASS      23.91 seconds
CheckKernelLLVM               PASS      25.63 seconds
TestRunnerSetup               PASS      557.15 seconds
TestRunner_l2cap-tester       PASS      15.75 seconds
TestRunner_iso-tester         PASS      15.67 seconds
TestRunner_bnep-tester        PASS      2.88 seconds
TestRunner_mgmt-tester        PASS      84.91 seconds
TestRunner_rfcomm-tester      PASS      4.20 seconds
TestRunner_sco-tester         PASS      5.14 seconds
TestRunner_ioctl-tester       PASS      4.29 seconds
TestRunner_mesh-tester        PASS      4.16 seconds
TestRunner_smp-tester         PASS      4.04 seconds
TestRunner_userchan-tester    PASS      2.95 seconds
TestRunner_6lowpan-tester     PASS      4.09 seconds
IncrementalBuild              PASS      36.93 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RFC,bluetooth-next,v2,1/2] Bluetooth: hci_conn: Stop retrying exhausted eSCO settings

1: T1 Title exceeds max length (86>80): "[RFC,bluetooth-next,v2,1/2] Bluetooth: hci_conn: Stop retrying exhausted eSCO settings"
[RFC,bluetooth-next,v2,2/2] Bluetooth: SCO: Allow a 12 ms first attempt for transparent eSCO

1: T1 Title exceeds max length (92>80): "[RFC,bluetooth-next,v2,2/2] Bluetooth: SCO: Allow a 12 ms first attempt for transparent eSCO"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/sco.c: note: in included file:./include/net/bluetooth/hci_core.h:151:35: warning: array of flexible structures


https://github.com/bluez/bluetooth-next/pull/1491

---
Regards,
Linux Bluetooth


--===============1723011091466622650==--
