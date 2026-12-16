Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394723;
	b=xUrjnlisjKfKp0NkF4s7TTpLT56Q/nA7VpfTSVtnUKzW5h8NtX/jO9/MWfx9gegnAZhR
	 W2jPPHyCackksscn0buqAukiPVNE7V0uQBHgpQF+K24IryW4iVL8EXIzCT3kcgzgFECrI
	 nWEhkadBH9kooNCAFTTmqVI81d6ha0sc6xYIIX/na2Nepzi2rS3rnNzpZGAYJ0d3y4ZJl
	 90gRGT89I/NwBb8r7rGPfEmSJeFVraIHzGrKO1xPXudUh5uGxWUN7L2TlhXImXLYC/hfg
	 6taROz9NiqO4XbfYhBphMIohJOT1WiUqphGCPBnFxBKKoPEfHIOjGoTxe0AA3iRsPPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=axY1izO9xg9+70bYB5e/WH9WSUUGWr/eWSQp2Z0F6z4=;
	b=z7WZe6lKLPkF8Kb+6B7ym+GVZ0jETSpdGHco4cV15D3DzFRU29fhQZ+bpaJWMMBt7I3z
	 IHMb57quStccljB//4n98z6Au7IeIFsTonmYhUA9jpg8B86fyJZiCDgLoTJ1e+/uKHHRX
	 cfUbXpmMaFxRRq9LeI+0Nfb5N5nwZrNHgHtRtAM25OxIxx+YIcVTcd3KrtLx8Z0xhQG7u
	 Hlrvm0cd9ymn1DmKmDeAfo+avx6x1tQHABKoszhWPuDcymIQvxph3EU5BALw914fqDLl9
	 3SaJv44/lh8bx9UqH+HxfZvEfL/GIs9oT8SCyrWVKGV1OJAaBHPY63cD0IZ6lW3vLZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fi7igM9S;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5AB606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 04:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD5AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fi7igM9S
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-499f20c7054so810721fac.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 20:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797394721; x=1797999521; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=axY1izO9xg9+70bYB5e/WH9WSUUGWr/eWSQp2Z0F6z4=;
        b=Fi7igM9SkqzEAGgvGh0j10K0lcDaKn8jLuL66/GTEBR0/pF8nKyzIJa0M9f4hO2rN1
         e5HAmUb2f5wUK9HMpt/e8LgHl6tVWdp4Lg7YxmWmu0wwTGvgmEyxOVZ0IcFwBHh7ELgG
         dSleRnyUZ8/2x2iD4b2j7Cg7iqX4sFg30ZEJ5hCi57be3cji7Bq/uObLN3y9cS2S9Uee
         NkiAsryNwSYCd1KQ0JYuFM1VTD8J/2NBTgjN8Qo47KI9psO6yP0phivglinbE/rvbJcR
         CpTT0gxM4+FmrdnDbPpT3+tGMlVLQEIW28rmveW1roju5yXvN5P8nxAOfRyWgHIEmCzZ
         Xp9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797394721; x=1797999521;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=axY1izO9xg9+70bYB5e/WH9WSUUGWr/eWSQp2Z0F6z4=;
        b=iWMfrXchwwc19NA1rpdimDTYcFAFzgvUJynl5XBFHD/w+cuTj3k+vnCS2T8/OxGmq2
         L0wtzlNJEChYKYSi7pEmuXtl4rcARF32mhSym17hVkjbajWh3lDwcy+5NpapsMsAJLsi
         cQ66mi2zUVCUf1Z94PPt9wom5sWbyE/rLs8dnW2QqZJI6aq0xcit+ENAZQuRBcZbT8Zk
         SYiixi8iLzJSRpuA4b9HyJJnWN/hDtRQY8hqWoIWzpUXEMCYBBeH44Vlbd9jX9ikXddp
         k1WW2WOL7jjr86fgURoTXuqxTgsavonIn53gdVfCoUEIHx6OWcvEMUAA3/hmvEMtQ8cx
         1xZQ==
X-Gm-Message-State: AB4q+uEQL7dXuD1FbwhM1UvKADiKxqNOW6ac926q5csQn+2uoSyIKXEs
	0+s1tnq4UMhv7x7rDk0uJrqDJHb2TLOtxZv6DdijImbbPqRqXFoAof1RC0wzkA==
X-Gm-Gg: AZFdTZdwdIsRJ+zhiXI8NeT/9KqPUjxDNiN5NB1JbuxEVXCYM6tLQdFr3622kf7gdRj
	66vQSutbZXhljv1CAmpl+sHTKuIDYqsfc8q0Kb3tgRKtB2NejcM34lZR75BCka0luwFUm7nN9/W
	/GvrF2nAtgivUriVMkwKUMaFICutTJresWwIFNrMLIGc8vw+MnSfgMMx/qbktrpnE1CcUO3WF49
	rthesKB74p1hfZ2PXl+Eu83VqJIn5le8bynnRf33Ke+RqsuLIO7PgbRubB9OcktSl8NQ0uxWemI
	nN2EVvjgfJtWB0Wd0EQIcB5esOV1jVrRlfI0ABqQc3GPVCw3Hl99P3EJFTnXmQBQDiK/5xl7E8h
	JHCSOXFFt8vRtqfKoz7crBBVQUd5ulUgO3YzFWiW9ycAz7c9gZNKOwlRdTd91MA5zuLAmqZRWtT
	4kmNTL18G/dRTlFDOfqP5gZwViXh9UuwKtvQUDdPZHdfN528GOfg3fBk9JzGTKo6HhByKZYWYxV
	UFacNB23kYc43cOEzuBiCykW9yawNK4Z4tdA1EKkhUcDBbHkNeujUy2OdLsSpS4wAisr/uUD6Kh
	CJGZj+I=
X-Received: by 2002:a05:6870:3c86:b0:4f3:5dde:13df with SMTP id 586e51a60fabf-509247c6b53mr1143688fac.55.1797394721528;
        Tue, 15 Dec 2026 20:18:41 -0800 (PST)
Received: from [172.17.0.2] ([20.29.31.253])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3603571fac.13.2026.12.15.20.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:18:40 -0800 (PST)
Message-ID: <6b221120.318e7587.28510b.9787@mx.google.com>
Date: Tue, 15 Dec 2026 20:18:40 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6794757065131626317=="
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
To: linux-bluetooth@vger.kernel.org, manivannan.sadhasivam@oss.qualcomm.com
Subject: RE: Rework M.2 Bluetooth instantiation using the auxiliary bus
In-Reply-To: <20261215-pci-m2-bt-rework-v3-1-f4b4640f886c@oss.qualcomm.com>
References: <20261215-pci-m2-bt-rework-v3-1-f4b4640f886c@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6794757065131626317==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1243923/

---Test result---

Test Summary:
CheckPatch                    PASS      3.36 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      1.21 seconds
SubjectPrefix                 FAIL      0.46 seconds
BuildKernel                   PASS      20.66 seconds
CheckAllWarning               PASS      23.53 seconds
CheckSparse                   PASS      26.57 seconds
BuildKernel32                 PASS      22.27 seconds
CheckKernelLLVM               PASS      22.56 seconds
TestRunnerSetup               PASS      493.86 seconds
TestRunner_l2cap-tester       PASS      15.65 seconds
TestRunner_iso-tester         PASS      11.15 seconds
TestRunner_bnep-tester        PASS      2.86 seconds
TestRunner_mgmt-tester        PASS      83.67 seconds
TestRunner_rfcomm-tester      PASS      4.14 seconds
TestRunner_sco-tester         PASS      5.02 seconds
TestRunner_ioctl-tester       PASS      4.18 seconds
TestRunner_mesh-tester        PASS      4.10 seconds
TestRunner_smp-tester         PASS      3.97 seconds
TestRunner_userchan-tester    PASS      2.86 seconds
TestRunner_6lowpan-tester     PASS      4.05 seconds
IncrementalBuild              PASS      26.55 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v3,3/5] power: sequencing: pcie-m2: Create auxiliary device for the M.2 BT interface

1: T1 Title exceeds max length (85>80): "[v3,3/5] power: sequencing: pcie-m2: Create auxiliary device for the M.2 BT interface"
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1381

---
Regards,
Linux Bluetooth


--===============6794757065131626317==--
