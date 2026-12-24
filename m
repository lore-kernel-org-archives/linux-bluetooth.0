Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128944;
	b=llEMNQKh3x+GOU0U5OXZZVpBpxbeLMXd+aRG2Fjq6wb/+lJDUCKo17gouibHVQ5ySKqE
	 9xIrZl22Bxyx81xQNpFE04QTQnR9/eiG4dHnEYudTHJ7jzEVX5uP/JuNhxWjScWdaQxK9
	 qH+IUPC9F8HGFyNZ1cAlazk7ei0hC90Z/A1yHsB89tcwOLq9xeV5vO75DvoVdr3POjONl
	 GtvXkurO+tPdP/3xVwU3Y4Wglq9zM6Ozf4Y0MmFCXilFiXG+xSugIMFuK7Sq2tKXOtr6V
	 tw6GsPShxH/wtnMRaWPboxcswOYNOXqFfwyn53n0zBL5hhZzF2NgVr2xeiVE1+BwGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=0nCLPWHsYlFJeofF2sctdcBD3RW37dt+G5H2UcM5z/c=;
	b=xKdBMrvaduvMGD8/1bZwgRzSwHTVleXy/Yw9dLk6APR9lLQprgIulw1PzXqjyEKzkVMs
	 I4srknB4lL1fxsylYMnHpmo5UOLBfU/rDtuJlpzQbaCbKubivpxUQ9Rr5BCIoIf7ddnZ9
	 bqWTqrofk+uQzovbyChtBs5ZhOnTsPNIMYGFh3RFsf5L12HL/OfcG/62sMYL4AEF9vqJP
	 MQloF4d95n1b06ui81LazeK/DBCZPergFWlBQzAJFZfjKrFrgYhFbOQGMIZXjN/VZ9+mV
	 E+R279KxPn/y90K/Jjp6abc8jz5VcZddjRFZmqAk8LzvKH+va3qyASt1uV38j/NqkRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBaTBOM9;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A61C606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 16:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A61C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MBaTBOM9
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b0361b7cfso279216685a.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 08:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128943; x=1798733743; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0nCLPWHsYlFJeofF2sctdcBD3RW37dt+G5H2UcM5z/c=;
        b=MBaTBOM9Kfkkq38AvYxtZa+7F5XnH6VarYVjZQfuKxAYeSkBz90nIjwiHe909jwcQw
         tSYqgYfvajQAaFVsJll/PJ7Sm8nmI3JVU4POxWPtyMrxhBsm4cGI0sCwywMjYAPTLFlO
         o587kePKZ+3wL4F9FYK4fS+roMyrqUXOmD3ZTBgtiFekuIMG0mylU/QXHlz4X8J2RL1H
         xZaL4DGsS8r3Zu7Y1j3tJZ+9aQvaH8j3qBlxkd80gshrtU8ASepWv/sdGt2igVXhbIId
         LyjJ7uMkcfWFSU7SGcxLwfs4QxiGMPPyYtSNoHlUCP/pV9XceOSvHPvnb3cE9/lKIuS7
         moWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128943; x=1798733743;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0nCLPWHsYlFJeofF2sctdcBD3RW37dt+G5H2UcM5z/c=;
        b=dmTwBBBJntk8ZNH09HzOok1BAmSRVuVdPptj8xGeZLhMOdQ2O60uJsTbTRjY3tUymb
         fnn3tMbqNQnwSAASM6clb3yZe3j0IGhmFtBV8fFmJ9phJeSgvfQInjDb8jYe2L5EONRX
         YrMzF5N5fC7/QX8Vu7zJ4Xd3zDlrZOjZPNbeIbY9zN3uEXRFG8k4lVRahfhU3JKDqbBk
         bIwLYgLuWmJwe2W/3w5mwND2mVz77T0r+wuHevKUR7fkRmiiqznTft8BGgQ66j7DO/SH
         ByUpDBdohFlhdZ1PMac2MzFoKsiw7o6zaENNK7rDmf/5ltlZE/EncrgE38VeHTQat9AZ
         rH1A==
X-Gm-Message-State: AB4q+uFRKCTUttuQWqYrQJep344BITP0QYD8f81k4ryuaVVJg/CmT6qr
	quABStQ/Id2hfYx1Bz855ua5vR/F1gZnrUryijl5lLB0L8cqd7mlIh+DavWk9g==
X-Gm-Gg: AZFdTZeFbtkRMmMtcX/HMy3oUkiJrhOOZ0w1yfVbGWXS61yuIdg1/deFkiPsB/5ZewD
	s9O9JvkG57iM7ysHYDHUMMmWx6i32mW///wp6jE54dWmXo4kqntx/8T2yXY3Gouqt8LBEq226XB
	hSd3kj2/Gkf+hL0aaXo99TP/T8D7ELRopL5dBY9HqrHe8mXySZyxGnkbrraCZWTwf+wi8/dupUK
	CCJWgpR7Hx2VpWAeRDu1c/3vv2AyHsvRhenh2zLSVeNNDqXbNu0eX32buYx08UCgU2qajVZ/M+S
	8v1f5oHcvmvKaanHOcC03vvSrmadl0y45YHqzXcEy9SWaU84aSKNMvV9xM2dS9bajzP2cvMtc07
	gXlISIY0RLFPbLLGwzi3DH6VakrejUOkSOiAPIe7IyUpMabsTmDwRSESgWq6yZyD7ZyNr0bynH1
	AnnDCPiVD6LjgeCZYa/vWR7cRM5bouLZx0gXpVnC3fRBE4JE+DDceZAN+dpAT6J/Xw/pCjSUVJf
	00793Ae/0utlZUFrEHLjxgn3ZgI8yLci//T9AkGlyeB83cQr7hp7hPTwKGYsQt++tVyyYVYIQWV
	XPsLbR5wocCfb5u0lH4H6eD8rMoBfQ==
X-Received: by 2002:a05:620a:17ab:b0:952:56f6:9b47 with SMTP id af79cd13be357-9562a6c6009mr1839961185a.28.1798128943355;
        Thu, 24 Dec 2026 08:15:43 -0800 (PST)
Received: from [172.17.0.2] ([74.235.86.193])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm1284091385a.31.2026.12.24.08.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:15:42 -0800 (PST)
Message-ID: <6b2d452e.c127f162.6b9f7.2056@mx.google.com>
Date: Thu, 24 Dec 2026 08:15:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0243999814954491985=="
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
To: linux-bluetooth@vger.kernel.org, danishkhateeb03@gmail.com
Subject: RE: Bluetooth: hci_sync: Fix LE link drop when remote features are slow
In-Reply-To: <20261224091129.416082-1-danishkhateeb03@gmail.com>
References: <20261224091129.416082-1-danishkhateeb03@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0243999814954491985==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253002/

---Test result---

Test Summary:
CheckPatch                    PASS      0.79 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       FAIL      0.34 seconds
SubjectPrefix                 PASS      0.13 seconds
BuildKernel                   PASS      31.91 seconds
CheckAllWarning               PASS      35.99 seconds
CheckSparse                   PASS      37.69 seconds
BuildKernel32                 PASS      31.34 seconds
CheckKernelLLVM               PASS      33.37 seconds
TestRunnerSetup               PASS      768.37 seconds
TestRunner_l2cap-tester       PASS      15.70 seconds
TestRunner_iso-tester         PASS      13.45 seconds
TestRunner_bnep-tester        PASS      3.22 seconds
TestRunner_mgmt-tester        PASS      90.50 seconds
TestRunner_rfcomm-tester      PASS      5.55 seconds
TestRunner_sco-tester         PASS      6.70 seconds
TestRunner_ioctl-tester       PASS      5.53 seconds
TestRunner_mesh-tester        PASS      5.49 seconds
TestRunner_smp-tester         PASS      5.50 seconds
TestRunner_userchan-tester    PASS      4.32 seconds
TestRunner_6lowpan-tester     PASS      5.42 seconds
IncrementalBuild              PASS      32.08 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_sync: Fix LE link drop when remote features are slow

32: B2 Line has trailing whitespace: "    "
34: B2 Line has trailing whitespace: "    "
38: B2 Line has trailing whitespace: "    "


https://github.com/bluez/bluetooth-next/pull/1443

---
Regards,
Linux Bluetooth


--===============0243999814954491985==--
