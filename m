Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082997;
	b=kVm2KGfmqRUg0LY77NPZaOyfC8u+w4D7UeYEmYwQtQh9v/4i9XzBtY6wNNG4sRSoXmgr
	 NR6OJHBoKravl9zjvq3N+mONpJds8spEUZ54mEZ/bc4CyT0Mzh1Yb5t/fU9xCd8aqnT/O
	 8ZJXqNMSGq/kwNIkG/JZKIkLW2PSyvm2bfXgeEJxO1wwyaWlwV9w2fq8CKeG+YbYzXSQA
	 tELEnKa9HuUzDqfoGVN8FvIVNZQaOZOjxuDIAeBSSGCfuyaYzmjGFAVa5JSiqPRIDZxIF
	 39YIQ1lZHutuis0AqGNtRRo6Pgs7VrEtRW+sW03vP4Q/4J5gzorboUsSQqaM6a6sjag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=juoHJCThhngMwWIYg3QNnOrpqVePB8p3HR2KvWBqyr8=;
	b=Ke0vWdvnl7zpSmPyYEc3Wq4jKfmbjINVRkrl089o6G77pGzyCKUeNjzckJ4J3acRsriX
	 jbf9Op6ByIQkUAqY0a9uCrvFueeIWnjpAYBjpuQ3KSMQgMwc4zTQU/YVcm3gZk+GkSkv5
	 hlt5E76z7KCDKsZRKM5ojfUlIH8kGrILNxKWOH2Om7McrPi0TmuXll7UWuZVI2QTp02si
	 wV/2+5DgsZ/WrFYtBBhxOjGKTNyovyMJ8QnUOWacoG3RJ1f/KERDq5EcNrtCXofTCHxS1
	 r96XMOSwPVRLNCRaQG4RI0dHZhqZTXbJB7aGPIXaMof1YrTE6Gu27ZADiqD0rpFx9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzPWU0yG;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA3D606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 23:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DA3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KzPWU0yG
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495d543b91so673110185a.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 15:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796082995; x=1796687795; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=juoHJCThhngMwWIYg3QNnOrpqVePB8p3HR2KvWBqyr8=;
        b=KzPWU0yG6bEpKQYaHlgL90e0W5JhB4A0jB45+q8dXvsRBn6KkpOF/INPwdhmspK5ac
         d7+Wqmr86D/hZ9NPaEZew1bbPr7cyjy3OoC1Nqw5DGq+QRPbX4oeMTZ1dsLoxl1585Q9
         PwUmrzqs8/x4o8HOB/JtTIQexzAXPf1rgBOLXdIHe6C9KQHsiWDeOqLufpjTbuwysDFW
         DXk1gdNCpYe29XkKTkFSYmS05ravrH+o4OP2Vl1LUMRpbSNeMkRr4AnwrS6SnRZ3bE6O
         pG0hCNLfnR1/vkUTv1lrVsDR4yKcD5bKmujS67I/Kv/r+oCGcVJdw9boc0qQCr/Yhkp8
         viCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082995; x=1796687795;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=juoHJCThhngMwWIYg3QNnOrpqVePB8p3HR2KvWBqyr8=;
        b=hUlBRXjedJhnDR2UNRZzpDWd2l9QlI6Phm6jDd7O6F4OnMmX3J9gOsDZ73eZt4Wco7
         BJnkcIOVFvkGPXEYERAHqVXTLHUPqvFm/mNM5TvttUFJBiFdkJ6JYQmGyEWKNGTs8NED
         q76yZpvqfCiLGc/YgKRkSVqQuxs+02sktUmctMV4atyrlk5jp2M2OxYG4+XLHHuwzvD9
         JNF9hJcbKEfVkxtYnCC+Y8eZpWu0qhuxtgN8D7mW7lZ7RQbL5NyjUbt8DcgK5//y8h6N
         wC1O+ttk8kOBXdkwc3p9M49xTy7ncCvkm0WNno+i4F+4IG1eTR7uF4GIwDyjIR/ZMtql
         gU6w==
X-Gm-Message-State: APuU4Z/tiu6RXBut4g1SKHvB8S4O3R5hXjwrADcyNXM9O1BvbdysvLzD
	gALdg/loLAjRJo0H9Sqr05jOEkIcAYvOLYicAgXHaTxUKIsP8BE77UxqBBDwng==
X-Gm-Gg: AZFdTZcM5Lst9qc23me37LMsvZXk4BAOfDE0F902wOOuPV9X6BUqQEnrU/ioWS3CM6z
	qB5+LwE1C35R91OxpFVFO6FYcSKIfU8zeCHX9S8uW4SlICPuTCCMz6MzKNBOnNpPm5ZWhh+iwhv
	AiZRnyE5+Wou8w3G1+rUyJKUwWx4hBhfhxUPtGZLdpJ6ZgbnJTPZ13ubQaF6WsZ0O50EdEB8ODX
	lZcU1JItZFDcojOkl8cKC8Mwh9qzFxdaqt4ya/EgQqCf5R2mwk/2PXjSLATjGxOw2CFbGX6z3/k
	zjLirGPs1caOhpMN7Dh77hobT/A/lcqjb5OOTQiIkajw9ux8YDnOQJ4orRaytjF4Gfvga9zSuko
	QcNpmDqtPf7/vlGL7gqLF54+9wr8gztQsy42JH9+JfKMCUyuos52Ao7f7liwxGb6n2nLr2w1k3r
	uMO+IZUDMcGSdqcIOGK6EddnbeOP65FSZP9xIEsJbClsP5WNRc6KXOQDpM2TzeVHUxDc0eHOtxZ
	KevBF3RWYMOopQE7pg1zDZxxGcvkZ5/RteHl9h3uExrkXr6eTlbPY6zQC63SmxX
X-Received: by 2002:a05:620a:29cd:b0:93a:2611:270f with SMTP id af79cd13be357-949ba9baae6mr6432142185a.13.1796082995535;
        Mon, 30 Nov 2026 15:56:35 -0800 (PST)
Received: from [172.17.0.2] ([68.154.115.179])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3a646fsm2703770385a.22.2026.11.30.15.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 15:56:35 -0800 (PST)
Message-ID: <6b0e0d33.0f39aca5.1aaa61.456a@mx.google.com>
Date: Mon, 30 Nov 2026 15:56:35 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6002935255173666927=="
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
To: linux-bluetooth@vger.kernel.org, andreadaoud6@gmail.com
Subject: RE: [BlueZ] adapter: Load defaults before probing drivers
In-Reply-To: <179605857505.1239633.6683321244449767140@gmail.com>
References: <179605857505.1239633.6683321244449767140@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6002935255173666927==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227150/

---Test result---

Test Summary:
CheckPatch                    PASS      0.48 seconds
GitLint                       FAIL      0.34 seconds
BuildEll                      PASS      20.89 seconds
BluezMake                     PASS      314.34 seconds
CheckSmatch                   PASS      322.77 seconds
bluezmakeextell               PASS      102.55 seconds
TestFunctional                PASS      1249.85 seconds
IncrementalBuild              PASS      317.64 seconds
ScanBuild                     PASS      1211.94 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ] adapter: Load defaults before probing drivers

6: B2 Line has trailing whitespace: "takes effect only on the next power-on. The reason is that the policy "
27: B1 Line exceeds max length (81>80): "To reproduce this issue, use a BR/EDR adapter that supports interlaced page scan."


https://github.com/bluez/bluez/pull/2950

---
Regards,
Linux Bluetooth


--===============6002935255173666927==--
