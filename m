Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798541201;
	b=nTIkoTXJdObmtXtBxicll91dDY9ANAdyK9MgKy9dwsMZ+pK8K2aEWqErey0D4L/I4viE
	 vid3qzs1/e12eTHqbo8g8rJq7ZP2Bccqz+XALtBtVpVQ/RtCQEyC7D7JUvZ/ZWdONBaq3
	 EzU9yzvhA2dz7uYXXIkVS8eyaj3+8frupdpBBrLyG5KmoV2UdulrlhxcrYyAzBKyTpoQa
	 uDiMs1t4xV1usOxtt+I0EIVZPlTUULX0BSiAfNza7kr1+K/bBgVHdmG6Vl6hR0RfrUgND
	 h0FqycB+cidvhylfEYJrS81iVcsQAiZuVoIydmbHkxUbXSjK/8B7KO7wwnBN4muJHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798541201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=mA+DrFjteA4JO/g1SMYvu7ern5xnEPfKthnr22MLbOs=;
	b=yh/oAwjBT1GK4/3x4XxHLEbE8SVhuqngrQSqkCS3cYi8ZGaPHH3OTBeZxZhB2uWVp1fA
	 PrZslPbvivlFAmwFt3Vr2wCLJNXAMEiADLcdFCBhxakReALy8rZVm9bmQlR+fg9YT+0St
	 e7lGi//wZIsmGU+GG5lSDi8vIpVCYawvf4fh8RWOwm3C33fqdTcqprY4tvVSIy1PAb3it
	 85zbV8I+Bggu9cn4BB4II+Xw3ZlbSweVXZbDhT0S4+0drrFwMAYn5r/RFwDUfwq4FZjmy
	 mccXRDWwk0BTBlrkX2VWTeMrSaJ0PzuUnk3Q6PV9AE66Hw05HsH7z6jy2BiPqB8tUzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pySuBQ3k;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CDB606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pySuBQ3k
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5607935b21cso80658431cf.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 02:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798541200; x=1799146000; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mA+DrFjteA4JO/g1SMYvu7ern5xnEPfKthnr22MLbOs=;
        b=pySuBQ3keyuqlPUY2uCTLt2dROdHERj5lq9fwuWH0YJ0Wx2cyiOHT7qTZwjmdTAyeS
         1SEszIdYMAl0YnkNAjxBTdPkmMXJPAnGogHkUALTyr4X2aACwuTQqDAP7iuQK/jH1QPb
         zkZW/A11kMrMnnw9mI/f7RGC6w5jVddUx03g7AilrTbhr9tmlZpzKmqGauqKorZ3NVe2
         XQtzikEG5F3WjytPnRn6EZMfVUUE3GSg1no3nozhfJ0tR12cxIX7wTgMOu2WLA9XLDtL
         Q5C2VzS1Hd99kr1DS4X3055ujvT1Q0AvRA5vpC07e1X2prtxSfuMiINDXhLwSiR/SsaE
         I8jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798541200; x=1799146000;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mA+DrFjteA4JO/g1SMYvu7ern5xnEPfKthnr22MLbOs=;
        b=mLDvtWWi15nMoqtKlWmBPasxuZD5duBHvBdXZfV/yX2hqzbZOU3SdVhDuUcMF+JGgF
         7nGWQHccFxfRtjHTRxNjxinW/ZvxYDNlvFAPgVgJKDp94tB2Ux1AbZQmQEIm3rO2PXyL
         rNs5dXCPc0FuDtfW8QFd16nkkllbrCJ+E8MUPO6NsFFJFErBZ8cXIAk+dO4AIFAljw1L
         QtGIf1fJnFm5eJkUGCLqlSXfEWhX60wHQXPruauTz3tY/LD8ugEGJPk6VdkXXSdg2imI
         YgLzh7n6hISBoIMysGoLN3KCix0H5OLItU313acPaKAswkQyx5afkF/IUQKy/OYoYf3S
         xzwg==
X-Gm-Message-State: AB4q+uGGtNhvoUEJH0aRhin7dzREE6ArQ4j1pYb7fU4MQypotT6xhOVH
	oTBFPJlV74LHx2bhWilk5HkVt+eUwINN2Yu7CJcyldHFt5GnkIlgC6L5Io3KJA==
X-Gm-Gg: AZFdTZea0a3O1miBbWuXThVvYery1OKMRGxku1xRMIVTD+L4A8x4BguM/udKSs6BKB5
	kTRi1qUV4n2cPrmXKMbzUsUyxR7+JK0/8YgU3euKQYnTSCkrJEZnrg3Q5pE+g/mlZx8Nkt5w5A8
	iDheF5tTCv5pP0ax/gx8Rsrqq/0LNwTK4IjCZlcQc2jMbRfE+wAZ66GCp2OynOZgOpBUXJwPoJ9
	VPuZmLExesC/duOPO+UfPojCLzrFEDCrRQF+ZgI+D380XUk5fLW0LT23h1EmU+TENTjEGAS2whm
	q70CujQ37isAcMRJsz9AY1seRkJGpRzoq4fVjuG1tQaSVunU7uLkjBFSoePq74aipMo2jMbt3aW
	q/bJN1r71gKPh2cnNKhhTLrA9rmmlXwx86oq9+nrUrRNhiv1itwpFtk1gujFhCNBagNR+5R89e9
	gpgUPMmQS4U0wV4PYmei7qWegxe+SYhdzoWilHj4Re3ZYisfaqamNg0Jme9wf3Grc49o6v8K9GT
	5hpyPrl1kAV4aKaYxKolPzyI0sPonE19CXKujeOr5xQTtTG9GjaG/xivML2KLfFgzQ57gnD8r9f
	PGAkMdXw
X-Received: by 2002:ac8:5704:0:b0:560:35ec:2049 with SMTP id d75a77b69052e-5608f48ca31mr383326461cf.45.1798541200282;
        Tue, 29 Dec 2026 02:46:40 -0800 (PST)
Received: from [172.17.0.2] ([68.220.174.98])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66bfb4sm250165101cf.19.2026.12.29.02.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:46:39 -0800 (PST)
Message-ID: <6b338f8f.0889662c.176525.0322@mx.google.com>
Date: Tue, 29 Dec 2026 02:46:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5415184410253596086=="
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
To: linux-bluetooth@vger.kernel.org, 0xbeac@gmail.com
Subject: RE: Bluetooth: bcm203x: poison URB before cancelling work on disconnect
In-Reply-To: <20261229100919.2935302-1-0xbeac@gmail.com>
References: <20261229100919.2935302-1-0xbeac@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5415184410253596086==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256006/

---Test result---

Test Summary:
CheckPatch                    PASS      0.72 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       FAIL      0.34 seconds
SubjectPrefix                 PASS      0.13 seconds
BuildKernel                   PASS      28.75 seconds
CheckAllWarning               PASS      32.49 seconds
CheckSparse                   PASS      34.31 seconds
BuildKernel32                 PASS      28.59 seconds
CheckKernelLLVM               PASS      28.58 seconds
TestRunnerSetup               PASS      669.01 seconds
IncrementalBuild              PASS      26.74 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: bcm203x: poison URB before cancelling work on disconnect

27: B1 Line exceeds max length (90>80): "  Found by code review; compile-tested with W=1 (not tested on physical bcm203x hardware)."


https://github.com/bluez/bluetooth-next/pull/1469

---
Regards,
Linux Bluetooth


--===============5415184410253596086==--
