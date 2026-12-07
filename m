Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662632;
	b=CoZDgZxuaGHPFBxVYwGQxv+AQD+UqfyfklCPHcZ8cbQKHFm6rSvx+RX6S7H9OreUuQ+0
	 V8fDvNY14zZ4Rf9oBoKeNYs34DqBfOsMipvmSAP+SSD+WKmiuEOQZiPXgL3RnqVlbf02f
	 Ge3RsUFBWvufGOh4Tdf4q1bNFbR5hPdePXAwkOCHuJNrQmBm6aqaQlzUwtHjFe2OhU5Ep
	 EtviVGhP+UPYznuSXlwaCJHTNIl43fT4TaQqS77LJpJYZ2ldvtcemLiD3Brf4qwEygY4L
	 AEopPiWj6HeDfQ/5fvJ+7kgl9NfDE5+jvT0J/wMcx7HA2mMW6mARCg4bo/pHPVBJkLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=9Uu5bmkiLO9KzD7WU9oXTeDd6ClJGmWkNxrCII+Y3ng=;
	b=nFuRK68GVrrE8AwXcl8+76c5xtod3kXH6LecdfIcowCL3gSzFzg1RuKhDnY0HTUPg0eP
	 6Hi050TsQWAXbTXhojeID2RqpPucIDG4daXTo8syxt6dxBO09qBqSk021/J4rqyIbNyNU
	 c3PYcEy8EXNU1psbZ434j+m6bQwjZG2SxlaCdnWuVdxkyNZSI8QfDkPzrsuimpBCUKhWB
	 6/RaHyU4z95VAMPNHdId+AuW8Qz86BsZGD2say55egMIDIS4NPqwN6FhCJ4Z0J8UmnGqT
	 s5qVCBVRPJ5qs9hu8cRYnOGmZagH02/QzXzL/vHDfONqP6wY9a5saRL5AsLYOkj81/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRgnY9Aw;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E7B606A69A
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 16:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E7B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRgnY9Aw
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71b45386310so1786316eaf.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 08:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662630; x=1797267430; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9Uu5bmkiLO9KzD7WU9oXTeDd6ClJGmWkNxrCII+Y3ng=;
        b=GRgnY9AwIcIkJj6vKqAV76XEFZH0gIfGHj7Wl3mvIA/hWHMbrIHWJuQbwuHCSlHIPf
         ply1oQQgAFgyMmSsUYqWGt3CAVhW3bFt8/46UQttmUvvig9/SbgWO+rLZQVl6OJ1t4jd
         JUtqmZj2fsAbtgixlMg3iQftP1dppclEVReSrUOLGCheKRlpiHzMXVBxCIseqo6tXToI
         CRAdOKnto6UwTq9bH0w5hlNA/5v/aIPfEhT9xvfJ4M7Hirb3a55oFjM6PgW6Lz6MjEx3
         aYlJLwe1mUtLdEgPfpGhNMLvT0Y5gcv+PFJjGdiLxEpo0IK/CKGcR5CXuPsBtMmLh0Y+
         uXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662630; x=1797267430;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9Uu5bmkiLO9KzD7WU9oXTeDd6ClJGmWkNxrCII+Y3ng=;
        b=TtaNZyDMafGcO1wcTcxnp0ES5Uz+xigYtxPZZEhtcbTsAQpN6crFlH17Lso44DmTsY
         n+2IY49NmkVwwC8ytZ13QujXiSPc6xBkES1wjoIlV14b6xJZ1F6ICmvBvBbwjFDuDZ5a
         bj7RJ/pbeElzm84JWNVv6bAkVr+izRGdwoZRj2+lX0uybV1di3fvgh3IXjNBk7ETC6GS
         617HhkBUQIUrM2R2k6z3yl8qYwZOhj06Qvw1zSS0dz5LVgBKMUWA2QD6VKEUzHPg3vkJ
         cl5GuF8ODvhH+AAL58W/EP3Mj94wBmyPHTz66OttNXZNfPn2dMZGnTQtx1DRcGwhu1mC
         ZkZg==
X-Gm-Message-State: APuU4Z9o9+5v6UeJ1I8up3kiM7CnwWs7o/3u1n3kM0ybwodkR6ghRbI4
	aBTlScfrZyuUZ+1Y7QKJ4kkfSraJfJmuEnw5Q87dG8ZlqdG7Ir3PRrL3SkcIRQ==
X-Gm-Gg: AZFdTZeIwAK7QYRmnlOcMK5e9WwmB/XnSMwZeJYr0AJwu0m7ozl4hh5SeW9m+J3sdiU
	cfhDQ65jPAyM0IDGYxIscz4e+MjWUWkAuSWSTH6uL0Wds4YmGsyPTqniqsEXi9KsqS4ZiVhONn+
	eO69PMZ7NTiseE3kHwkvYitUOvad+HcbTun/zut2Dukty6ja888JVlbtDeIvvwaDfKVxPcuoH61
	B0e7iQcjEUFCoA+n8lVzxFYi2V/o9CbJ5eCc/4slr1k405iQKbOU+fgUftrAnHdU6snGqHuliwS
	4rMO73wHjrF0gwHSv5fAvO2ndemSvzx/mXfXe3+AzZbWPYvXewM41SqSr2fGlqiUuUftlD3p4ts
	72oHAHeK/hXFM03Ln66agaHtgWPhDCQvsfMgJD0l83R8D40xihG8ANdVk0Gdw5XSeMdwaM6Pfq4
	bPo893IxIlfL5KKdnSCL16rxE9iHfkqjp1a/uE+zvTh0RaQGR/vF7mskP1fMPItfJTP4feOC2sU
	HAy8BmrAajdoytgiSSelJ+ewDAQapcIw1qNSw18din4PNBt59NI6uhSF43oka2b+4I6cwPSa1uR
	xVlLCX1V
X-Received: by 2002:a05:6820:7610:b0:71a:fb85:d08e with SMTP id 006d021491bc7-71bf20924a1mr6012725eaf.67.1796662630594;
        Mon, 07 Dec 2026 08:57:10 -0800 (PST)
Received: from [172.17.0.2] ([20.102.235.85])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f07esm7508038fac.3.2026.12.07.08.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:10 -0800 (PST)
Message-ID: <6b16e566.efea58c9.348b52.4daa@mx.google.com>
Date: Mon, 07 Dec 2026 08:57:10 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0166212652858844692=="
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
To: linux-bluetooth@vger.kernel.org, chandrashekar.devegowda@intel.com
Subject: RE: [v8,1/2] Bluetooth: btintel: Add TOP silent reset hooks
In-Reply-To: <20261207143213.3804076-1-chandrashekar.devegowda@intel.com>
References: <20261207143213.3804076-1-chandrashekar.devegowda@intel.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0166212652858844692==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1234478/

---Test result---

Test Summary:
CheckPatch                    PASS      2.68 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.62 seconds
SubjectPrefix                 PASS      0.21 seconds
BuildKernel                   PASS      30.32 seconds
CheckAllWarning               PASS      34.53 seconds
CheckSparse                   PASS      37.40 seconds
BuildKernel32                 PASS      30.25 seconds
CheckKernelLLVM               PASS      31.83 seconds
TestRunnerSetup               PASS      719.59 seconds
IncrementalBuild              PASS      29.78 seconds



https://github.com/bluez/bluetooth-next/pull/1307

---
Regards,
Linux Bluetooth


--===============0166212652858844692==--
