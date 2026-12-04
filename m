Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371550;
	b=riZaZ89pEdlzTMyKNhzxSIYDPc4j+hSX4kUdx6pXSYf1VFeMkfNAm7hgYyKKYX5fdh/V
	 tnMDTqgMQ8fkiVb7qIGf2bLrefcVBkMsLQNJ2ZRJGF3MvmNCvU/pIv0i3XCfLRuJX1xHv
	 qfyOFiLPRuiudh/0DrYevL7h4CGaHQVjtDM4bf/U4IF/suPBP1kdo9u0UlNRbW+SuJyyB
	 bHaeqPUOebjyh3IeKvehtNEY839eF3KiJfTwIOsYw2Tlpzk9h+1Q9o7TpHSgB81nu0X7a
	 EECHrgS6aNN7dzhSC93vh5dUW1Z0ptwrFHCwLsWaMOQDUYHQhef3SFS1Pot/Oq/WcTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3VfhmduTPGGGQquna4dgOczPAo4ADCHs1+FAMI4ipUQ=;
	b=4sjMTXNaW7w6zcB4byhxtThPjUpzGl1SSb92RZ0MFBN1nfxiiY1HsWRFKTqYhvCQRcPT
	 6jVaBpQn88t6/1c9CElgEVYNm6uXClqcVFxD0Dbhn0kGUmxAAl8t2GUhclDweBulF4iTn
	 BbUZluspTV5rN30wvm0sLn9gpv+w/e2Z1w0zXQ6rfftMw8cJ2jplZVma173iFZof58WrC
	 rhn/SRWM7kw+m5AvAsN7gDyl7HUvEdY2TKlYGE4m2t6YX7KOyACQf8rJQODzzEu8/BDIf
	 R1FiL8evntsNghM8f5rj8bYK11+FHgQ6JLrn+CrP6q4hKVCEuRKSoGZTE44hsayAlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDRgJIc3;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F74606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 08:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F74606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDRgJIc3
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921e822b7f1so2156996d6.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 00:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796371549; x=1796976349; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3VfhmduTPGGGQquna4dgOczPAo4ADCHs1+FAMI4ipUQ=;
        b=sDRgJIc3QfzGMQSMqYG2tPZG620kknnI7deW8qNrdRf9KcDZw0WEdAmQysNYAXBAlb
         dbsBlgpRcOcH/0MhkDvd3PrPL/l4wzAYy2DyY58lEmHOyrSAlFXYn/7Dvt/kHMgDZuBK
         7mzhYOfjzk4QB/jRQGHEWRlwGt1nCVP1E8u3lGVJbvcG1aJjBY50iup53uXSB6ezpyrJ
         WJcgtLiVo98e/EElgw8HcWXXU3GrFmAj1S8fZlmvjCAP5qdP33nPqbPFnjUL25BmbFUJ
         djmsdsXR26a2ilLX6Ll1qFtN0CcFMzGLcObXrT/Drx0MkE27pJQ9slSfKiHy0iYJ0VZG
         h81w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371549; x=1796976349;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3VfhmduTPGGGQquna4dgOczPAo4ADCHs1+FAMI4ipUQ=;
        b=PaDf+DKFdEsT/R6o9RL1f2Wc60jp5smomRVa2dNbG8KiHkPNf67KhKv4fmExVpO6BM
         h4cXD505bRdlyb0DdaGIDzjPYnTMxzVOqqGDGyw2qvso2pL18c/8rhSax0Odftz2jtEd
         +h4Jjyz06uziuwiaCuykdqJBJHZdN+ct6+ltxZ+JcQFcrKMUGf3cpFwXgy1J8YIpTKsm
         LMwXKsHzXPECY9Hzanq3ui6Ze+1nvHjyQVihtM6Hfo0hKbv4uQ6lNXT69TSnpvjsRms9
         HBpYvSpBeCH1APz7D5T/tziK9tskY2HM4lhfjqjjce7sSMLM2TYZGBbamievcZ/it4tX
         O23A==
X-Gm-Message-State: APuU4Z+dIfT9EGK7Issms13NsIlq54VxVDigUYl09wPGoZPMU4eVEP7P
	+34EOZ2rzdqQi9bw3cvL0iFnEhU2cUl9fIkQtqdfHs32bMD6hT2VmM+BXmYdug==
X-Gm-Gg: AZFdTZfnJVoUHWRilzaTCeKThQpzTbFicb3IZ1qhzRk0qC0WbQebaMDiL8kNQP10RsB
	bhficLC0x2LzjK8OOccKxGljgL2pSJqB4IyrjKs5h10D+upWiCRZnYzczUTqR8+8eYZ6Hgn1ftN
	5SyR5MZrB00z2RENEtCRJH2Fg6rtNAqqN4DiyYlmkl688X7bXI1xzi67ARCNJEapNMadMPcFlZk
	MZRS40ppCoRC5oMFYa6qLT+hS2pHiGFc2esE0aIZVR2fhnbQqy/yuBbyzCMquGpen1kaenGcScv
	NsEt7gVpPGA4QG5dJa7ik5VBCLsr75mwmysyrmS4oKP/fyLF5owXifnfq8v/ZzOL8eAwBvRo80j
	objPGeAYSjlgYXPIGX/ykdN1k5UpsZBFO36gIkLOTF552M/Y1Rxg4r/EPBy80LqF2yva38KtD/Q
	b4Ve3drIIO8DNkCnOYC8wuCWW7/nvrD37G+2v6pW6VoqgO5Hj28YVo7flXUc6oiMGMKAptRpowg
	AtErlLW2Jt+qTBYPFUkXMEGFcTkJHj8r6OkojMAI5RgoQYeFsDH0+wz4K0IT93P/5zDOxmu5yKT
	RRtGNaffur+0GtsSbqi9uQ8pQYdg64cYwnRMCtmglHIRuV6/Ditr1Q==
X-Received: by 2002:a05:6214:767:b0:921:1090:2dbb with SMTP id 6a1803df08f44-921e246533dmr17602326d6.22.1796371549385;
        Fri, 04 Dec 2026 00:05:49 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-118.compute-1.amazonaws.com. [3.41.210.118])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05953a0sm17681206d6.28.2026.12.04.00.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:05:48 -0800 (PST)
Message-ID: <6b12745c.d4683edd.1b07ec.b8d8@mx.google.com>
Date: Fri, 04 Dec 2026 00:05:48 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3822376549787561750=="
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
Subject: RE: l2cap-tester: Add tests for changing LE security with SMP pending
In-Reply-To: <20261203181442.774979-2-luiz.dentz@gmail.com>
References: <20261203181442.774979-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3822376549787561750==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1230989/

---Test result---

Test Summary:
CheckPatch                    PASS      0.84 seconds
GitLint                       PASS      0.51 seconds
BuildEll                      PASS      13.31 seconds
BluezMake                     PASS      202.32 seconds
CheckSmatch                   WARNING   184.88 seconds
bluezmakeextell               PASS      65.45 seconds
TestFunctional                PASS      911.38 seconds
IncrementalBuild              PASS      210.69 seconds
ScanBuild                     PASS      683.41 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
emulator/bthost.c:718:28: warning: Variable length array is used.emulator/bthost.c:719:32: warning: Variable length array is used.emulator/bthost.c:972:28: warning: Variable length array is used.emulator/bthost.c:1006:28: warning: Variable length array is used.emulator/bthost.c:1007:32: warning: Variable length array is used.


https://github.com/bluez/bluez/pull/2976

---
Regards,
Linux Bluetooth


--===============3822376549787561750==--
