Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880946;
	b=3wVPws9KwXQXHibEFzBt4LMtt8XIA2cCXU4XgZVDtmSSBtGeWYhwImDZ3EzWoKnjA/sX
	 y78GpR91u/xlqUuBArJ7DEzgEVJ4KWvktwWseamE++AcLGlPgd/iNSWq9oaF21zLbUcOa
	 i0IHcZCTfKnKn667+yXp3loL/uwQk7DciExIBdqSfieIOHVI1BOSt3gB+VxWv4nsSxSQn
	 zKmElYWq2wduoNrJHZCMypplTSOMfTWcph1Ov0rvJekw0wtqq9VVhBihWVnHvHAH1eGtw
	 dkTzfOp83UDMXXHuXEKcQqoo7VZqSOeusoRfyweGZceTl/vGgs57IN8/YOxkXFEIj0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=rnyndeFYa1H9waPSeEnRY5UCH9ePqf5fTZO00roRTJw=;
	b=4JE4krexwr4ekXaYb+HG6Ymn4JbDp68Kr+MAsInbCq47xwzuxyO85LzTeI94D1+n0w0L
	 5sxIWuDimy9xGuORUMO/cbduB/dhOQH3GWVXgiS9wyfwI2uWjnd222eLEn6ub7ke2CvP2
	 0aYSLCARvUoZr0jQb3pd1g/NqsjXLqQbjNCV2fLzgJsw7HtSMOj8KLdru+cAp0sJwU0Rw
	 ZJfYj8s3b4v+RkM9SJCLSBDC7d4rbhK4RzxBOQgQrdiHF0DYbPtXZsmpAHRrV23V2qLms
	 cPyWeIl8547JTVOyzXjKiqHzpTHFCUaztqCESjSdfx+hToJAXt4i9aeAe6mM+6f5fjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+7kpHyQ;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03015606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 05:35:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03015606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+7kpHyQ
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94a7badcc59so174885285a.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 21:35:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880945; x=1797485745; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rnyndeFYa1H9waPSeEnRY5UCH9ePqf5fTZO00roRTJw=;
        b=e+7kpHyQrL3Hpfj+Dl71CMIez0B9t6dwhXSBf89FCqb6L5p0r30Octw43TgvFCWEnk
         gGGf+ItSSU7YO7lYo/xPiV+QTbHKrTY+TEGnbSo+QHgw6jMUeTUO37paM44h4hUX7jXo
         ZBJnjUA9wffgfWGyOpdCQ1ioRkftgI4J2R6isfqgA05tzk3fo/9JX2DMpKAGyyZGjcK0
         jocU6xUgcMxMr9qlU8MTaKtlQNRbenlGycyDEUqgi81VOFoOaBofsQBvsgO725Mwo8qf
         7v29dbAE8xqDOY4HRBPQOGl2R7W9jipI4ixaJTBn+T7zf0I3C+zvmEuOv+C6BzsnGS49
         AY+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880945; x=1797485745;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rnyndeFYa1H9waPSeEnRY5UCH9ePqf5fTZO00roRTJw=;
        b=2Pe2ZStSzoJ3rYatoVqCUf3bK+GXPm+0fDiGMJQyKjKecGtkA8RO3K2bCmtqxCnLYL
         OuMJP2jESrwC0MJVGu7DlCVWC3VzhYXFHEEalpf7GST3YL79QX62dIy78AO3Ndtw1KGO
         TcYXfMeaUcwMuRzoBFwN5tbcwf9HVRMiwgEn0klH6dVSHArY9sq6vUPCtrdtN2RJXSPu
         vVmicw6UQSxVSkxImVituoPigZiz69TEQo/AbTaTPOc1qGnXm0OgFoHWpQRc0nx6NBjs
         2a1GgAQOBEoMaaUK/XKGVy3C1fXqwlUQr51ftZD03noDArsqic5VKeX2shnX/B2bSlOC
         ceJg==
X-Gm-Message-State: APuU4Z+pDsMTbNx05kyzCMSUb/33crhpBAwwVWt0ckoOmewo29Zvk70r
	xxCrONVphaw6QtmX7dh8NQuD7sEsFi6842vSAUlN9CSEyhlbgKjei4wR/C3Lqg==
X-Gm-Gg: AZFdTZdyLoGjFNfkBdjy3gUeGIgYEjrItgZt74GsloCweX2cUoqU0JRiHiF+XvxdFvW
	fX0wnSvuc25BX/v90QfAwTz7230iP1OtB9RjfJfPexb4+TKU0MwUmV270JWhGen1PZJm79QNyKp
	pIuYx3hLvs3e7zF4hDA47JNgVUR5d04aZerGfaG1/q+jlfvNCu13tFKbxtLBPQPgPxaJh90dUPt
	W3JSsQKK1DyNHacE9CGPQZZe6+LN2mxDoUJE0XjLw3KMq8E+h5fM2xrsWH5a9YU03Q4zO7rEWQU
	ruU1ZD2N+CCLLesO98aGbRD0ODH/TeNKKlWKjWwVBUMBxoljVqVqNUF46a/h9rHuDnzZRPXhiW2
	QuRNc4uYF63r8OZTwRxM25VkivrYkljxPFwMKcHqrpJY8Pwd3cZhKs4yG8u/Txtdgu5QKL4LjFp
	12/Ttsiy95q6mhzSaS7B/ubxewh1hkH8Uu98QaEfmDfvON329L9tP5tBj9JxMF9St7OD1NK+yvY
	CZlHwFPowWx0xy5j9a7Ch8nl0IRq6jJXf7xncVx44ul7Ch+JIvcthoZO+/b9bZ7
X-Received: by 2002:a05:620a:4153:b0:949:3ea1:3021 with SMTP id af79cd13be357-94ac2eb38abmr908537385a.68.1796880944638;
        Wed, 09 Dec 2026 21:35:44 -0800 (PST)
Received: from [172.17.0.2] ([48.211.213.39])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm358106685a.12.2026.12.09.21.35.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:35:44 -0800 (PST)
Message-ID: <6b1a3a30.ced8aaa0.cbe52.6049@mx.google.com>
Date: Wed, 09 Dec 2026 21:35:44 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2120215268973783953=="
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
To: linux-bluetooth@vger.kernel.org, radek@podgorny.cz
Subject: RE: [v6] Bluetooth: find an RPA peer's connection parameters by its identity
In-Reply-To: <20261210-for-upstream-le-conn-params-rpa-v6-1-8f5ddff2ee8d@podgorny.cz>
References: <20261210-for-upstream-le-conn-params-rpa-v6-1-8f5ddff2ee8d@podgorny.cz>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2120215268973783953==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237668/

---Test result---

Test Summary:
CheckPatch                    PASS      0.76 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.32 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      30.65 seconds
CheckAllWarning               PASS      35.21 seconds
CheckSparse                   PASS      36.90 seconds
BuildKernel32                 PASS      30.60 seconds
CheckKernelLLVM               PASS      32.07 seconds
TestRunnerSetup               PASS      740.37 seconds
TestRunner_l2cap-tester       PASS      15.57 seconds
TestRunner_iso-tester         PASS      12.95 seconds
TestRunner_bnep-tester        PASS      3.17 seconds
TestRunner_mgmt-tester        PASS      88.90 seconds
TestRunner_rfcomm-tester      PASS      4.56 seconds
TestRunner_sco-tester         PASS      5.62 seconds
TestRunner_ioctl-tester       PASS      4.66 seconds
TestRunner_mesh-tester        PASS      4.49 seconds
TestRunner_smp-tester         PASS      4.39 seconds
TestRunner_userchan-tester    PASS      3.23 seconds
TestRunner_6lowpan-tester     PASS      4.44 seconds
IncrementalBuild              PASS      28.85 seconds



https://github.com/bluez/bluetooth-next/pull/1331

---
Regards,
Linux Bluetooth


--===============2120215268973783953==--
