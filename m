Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478189;
	b=tzfTV5xwe/vPN1env1lsKL35kd5X1lurav1ySJ9VrwLP/QvbecYTuaNyMVZJ0gHMTe23
	 IEfAbFWgaQzyXpylhsieVi2P3j7oKAfXg3NZQuCAnhBgiTA8962uUTnWuwm+jRQ8RHMfx
	 u3/sAU/2ZEs8GQ+Q2Ji62i8Lg9+IMZzQ8nY/oRwRwfOrTVTsWc020ERuPF2l76U0hg7jg
	 BVKw/MCkrWEN6bbklAM/BPsqLxK8gfv0WwwsK0fMZYtQKlOext+wo2jYoBP3lDAk3HC9r
	 A2tYOn5mDgf9no9e26SSJPj6bTNCDvSWV0upuaEHOGtaQEy7fVfy3lHsi8DHV2h9seg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=GXnOx0bmu7lqy9Wvj/nccX7kmIcS1xh9YGEMrER9+I8=;
	b=bdswuR9cxPQ0LNWZLfPo13dPVjAz2xTUyNVdoKhJtk+xoH4uGSVUgVzqYiyUqxVtjWof
	 na1FUOo3QrOUUsyz+SCYDP9cIw5uwX36kMJ0gtH1p4zwLFN+JJgx3sv3MfXF9ueBLqLY3
	 RJrsg50b2jxjQIs7rfDZ3vV5DTftjLTucep4hx0B+49F75hJKcrLv+ZAdwg0cXytgQxhD
	 BaK8d9Gn2xT8D/e7zlWSIiDlSED2I1qYYtmqNsMFim0qgUEeY+mhGuAkcLOGj8iA+Ppnz
	 cSpuJ9Ub0bA56ImdAzLMaMw2vwumTgkh9tWw9IHe7d4TUeEsAIYoZMchieWMBg1cfbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrlq6xnK;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E54606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 03:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrlq6xnK
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91c1f548f87so2815556d6.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 19:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797478188; x=1798082988; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GXnOx0bmu7lqy9Wvj/nccX7kmIcS1xh9YGEMrER9+I8=;
        b=hrlq6xnKB+ADtWJV9NabuzqojfMPrP7nQDn5llhMZwsbuZaDEBhhbU93OL4gi7w6UW
         sjug/rK7SotqIS03CyhrD05Rg2tJe5jBHmj/Db/feZ8zRVDDJi6Rr7VMeSI1GuktQVuS
         JZt4+eePI33at03J4gRKESrD/SOpgYwvnnGIy4seSBFMi+EQod5IrSf0m0b1gFhLnjlw
         AnTkXt9wPSjRn688sf7v/dXcvF/ZhkcAlrc5qmYahdYTz+kMUmSsMgRFJSTHlJgX1RVR
         4IpiBe9EovKKCjz0h6pmn0ynYQIUKNLT/DMeCMj86xMnYXSVY9AOmRrNaC2OEk/puAmC
         KVLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478188; x=1798082988;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GXnOx0bmu7lqy9Wvj/nccX7kmIcS1xh9YGEMrER9+I8=;
        b=MzwPSHRz7sLqLHY168/ptc6lNq0qDfVfcouCfGk80JdAigsgqUNOfeiPi+O40NYi8Z
         +h1H7NiAjtvjSErxeR8rvurTr+UA7RLfG97KUOMpc7eYsQpTamNKnX4E5lXYPyLHCe19
         mA9P+eKHuMcdmo3n7iu88U7DHT8jxJBonVd30MOFVzflaJmUgRdZ3fZC06mH54h9NmBR
         PpdJIPiTeA3xG+R8mXKx5YtXpdadl5jJTGiQcxPNAH2QxZajwF1FaFheJMCvHlXtWZrX
         hxzlWbJVCO8RRwJu9qtf2QNo5BDCo6G6nkb+E5I9kEAI4xxOEROEpcK6CpNEM+C+7/Jp
         iFeA==
X-Gm-Message-State: AB4q+uEg+ZmvSK5uZQ61SGBHLnTVk+JmbZnm2Pr0n6o7KxZQI41U73Ln
	v/Bld9xYYZUWtB/0qtpZHhsVAK60/A34rr7M5jdJ+dTmXy9ws9QCHE5jRMolgw==
X-Gm-Gg: AZFdTZe3O0r28omsYwuuWPEknCFP2ubZQcyRhnVJPNAteUHfs4bIYotjSHFCabyUwt+
	HFC5nmZ4hW/HVC7tSgWyUwxo7S9PUK/mRnFOXy1i0eB2KCyxMnpfHSrpDtSn2G8Fvk9JHtfm/BO
	6jwivAwc+Rq+hgIPpymoZFL+7tNP3kKUqEHjfj3kish3r9e81Da8OsJpE7h+5LipYnh2JdrtrRb
	giTZZBjcg0edmvR+JiKnDIrO7mf4UuVOFNjX24/Iy3gUp+BCXNfdhD//G32I8fVQPNkLgfPk5q5
	Ih66dTdxNahd9zEh8mR6YPflWCRHikJj+xitRXK2DyDvTBn1p0pKuylxbSMUQjtZmMzsmkDPs3R
	MYjxKwbWTKUIa/HwQyJDiriDJZI0KaEKR9s3Cw47jyu7BeuJ/A8IccZrnGlalPCuN+HWUqoTUOl
	yc3WUkGAh/dmOnpLcDxrxx56iqZZkPPQJrP/jPc3GQ3LR9EG7Fh7+mF7Kc5pCCZvhJwKHMEfaI9
	dylZsbecDBJZdBsDbNFhrCKCY5X3E5TycbeNosOV06/4IoQ0Lxr8GjAzinGaKWCIpO8OY7vzndc
	f1ok3HopmKk=
X-Received: by 2002:a05:6214:5544:b0:921:d3ac:379e with SMTP id 6a1803df08f44-924533bce9bmr10536566d6.58.1797478188172;
        Wed, 16 Dec 2026 19:29:48 -0800 (PST)
Received: from [172.17.0.2] ([172.203.196.234])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243584536esm33832066d6.38.2026.12.16.19.29.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:29:47 -0800 (PST)
Message-ID: <6b23572b.ea38d9df.1aaab.adeb@mx.google.com>
Date: Wed, 16 Dec 2026 19:29:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1647214638391542384=="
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
To: linux-bluetooth@vger.kernel.org, xiaqinghuan@mail.ustc.edu.cn
Subject: RE: [v6] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback
In-Reply-To: <20261217004529.1011194-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261217004529.1011194-1-xiaqinghuan@mail.ustc.edu.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1647214638391542384==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246107/

---Test result---

Test Summary:
CheckPatch                    PASS      0.71 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.33 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      32.28 seconds
CheckAllWarning               PASS      36.12 seconds
CheckSparse                   PASS      38.40 seconds
BuildKernel32                 PASS      31.59 seconds
CheckKernelLLVM               PASS      35.79 seconds
TestRunnerSetup               PASS      760.89 seconds
TestRunner_l2cap-tester       PASS      15.57 seconds
TestRunner_iso-tester         PASS      13.21 seconds
TestRunner_bnep-tester        PASS      3.20 seconds
TestRunner_mgmt-tester        PASS      89.08 seconds
TestRunner_rfcomm-tester      PASS      4.59 seconds
TestRunner_sco-tester         PASS      5.66 seconds
TestRunner_ioctl-tester       PASS      4.71 seconds
TestRunner_mesh-tester        PASS      4.56 seconds
TestRunner_smp-tester         PASS      4.40 seconds
TestRunner_userchan-tester    PASS      3.26 seconds
TestRunner_6lowpan-tester     PASS      4.52 seconds
IncrementalBuild              PASS      30.40 seconds



https://github.com/bluez/bluetooth-next/pull/1398

---
Regards,
Linux Bluetooth


--===============1647214638391542384==--
