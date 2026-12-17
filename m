Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476124;
	b=vJoSHDL7izi4gL9ofex5ZqYQ0R36bdinyH2y31IgnRTTOJ6URsIuq4NB0FfeR7+hlNav
	 NSXcerSaZQ5jJVbW4th1euCvNZjQNL+VhBNHKjASy/JWCMvyZNPK2kXLAD+R37qNH8oXI
	 baETG8QoXt4zzQJi4S9nNbjxUCgCRvtpXoTQWsQxGkgEgyVNFomZM+eXVUEcqYUa+sRkB
	 jLJ9nSnGv5ialut97hG6zc9QSn+0JNZDxY/1RzKHE0bok7l5LYWyvCNosPmSY1AKICnPW
	 VrjE61HMGQmhSfeYOcawQATAD/mRTrdfFiTIilnZZTfo0ZVt8nyca/DAPRxd48qRz+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ijFQM3IcTofozkTi/47nqesd2uZRKgjyMC37yRjf0tI=;
	b=sbpjrjjeMSEZYIkcMLoNzaroLgUbMm5iYofhC6hGqdHHHgRm38tZ9gFJkkqEem3A6b78
	 DGlnFxPGXZ08EJlx2raf5zdIuU+0jQYw8wQXOtbw+PU8nK4BHiEgsmdCBZvWSIFpNiBqr
	 jDovdKtfSSqLFAAEz+oI2f+RXi1uswNRaQV0LRmKUilshz0/29HMIK6xBJ/vhqY2uqgMP
	 r3MhraIAgv7rC0VN77+Yj840Dm5E2fZ5T1nMlNsaivZjUneXJObLEipxsH6/8fmHpe2u+
	 XVdK400lAs5+5Wya0ZFiXV6TeWK6lGkT49ijNOjM6P2JB6ElAUFW65vluvR1UbEgupQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTpxu3Tg;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8DB606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 02:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTpxu3Tg
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921e7e4b493so2130076d6.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 18:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476123; x=1798080923; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ijFQM3IcTofozkTi/47nqesd2uZRKgjyMC37yRjf0tI=;
        b=xTpxu3TgyYFmy3tt9VP7lARZTv0cNVWRnK/gteHqiSCkUXjPU3FzHdV6rz+6zVZUA0
         Tx8mTLvAPjV3mb/ZgLwdQeh5IWLIgtB32l6hkASTaH+LWGUpHvdl+iex4P26GRAx3ruj
         bIO+v7ie3zJpxHYoVIjSvW9nx5+LUDdPa8e3R4RTxx1bt7Y8QpxcOW+Rn5/LXjvBUboD
         tBTwzRiGwfF4BAgqbDG/JJTvkR9Dls9slaA4D8r3o2uELH17Yfw1mJgWc/YD51yuVgt8
         pihvn5BIvM7G+60ST2roM9kGZrdg8fLyCoULLvwd0+K3M6dcKpxp1eeS0qbEIycfeCwA
         DZqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476123; x=1798080923;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ijFQM3IcTofozkTi/47nqesd2uZRKgjyMC37yRjf0tI=;
        b=EQqR9o6Rk5q+WyVeVk4KpI5+K2xnmKX9robkRwGAO5+nl5K1fYcPn948bq/ENjf0xj
         WnZTcm1Q+QRFP2zR4j6/De5HvtRYXsH3+FORWGvekhfdeL270ZYhPQ/Dv1ZSe4374z1B
         +aYPUjW9dqDAJiHlGrx8J/s4EGC6YlvaJu2qOWuSVZ//zcc+s5GU8tjJQm1HgBC6R6k+
         4WQingsYEeKT/VZFxyuogs4Q9xLfGl6ZxnHUY6t97B9RIR9sG8VzcR2MJYKvoz31KYT1
         thtZD3Uh3dRXX/S3Ll36Yr0CHaLfqO9mjL4A9z4N2MpiD1bGUXF4ldfB1wx+vES0887Z
         GBdQ==
X-Gm-Message-State: AB4q+uFG5nJCyuO2chGH+G6DAbqINs6s6ZrV9wik546vaNy+L3MJFavz
	t0YF4fQHVqbqzfPHkvk+7JlQQlhegw9KIWVLr7CVqVRZrFn/szzvYhl82pxT8w==
X-Gm-Gg: AZFdTZftJpXIi/7+SQqBJ1tQ0pMAdWXgn20d1oKL1mwG3Iiu7lm2vjTs5twyd7fbXH+
	HNwgiUqVbZeJDCaCkLMqeU3tuCvao6ed6Kb2NXa30/7yYNQxnsp2cY37MQUUUlR8pATcqVT4lfr
	3uRNXHDqzWPultp3XcV7wgNz7UrcYETYnJtFRFe4u+GHLUAMRcPlVg+3YfRUtZGB7yKX6LEjrG2
	FJZFz5QV5tTipMPfrxS0k8clII3l986XY3gmZYSObL7MANjupR8kZZKo2n1ilYIb2OKvSlymwV9
	tCKfH50kpIwcm87OW+yCIvVVexAClVyDO6FHvcAqL9Wss7qDFE6cetReHohdiMTHVRSkU+tFxqK
	+deat7oUWSmVpPFNprWEnqXuwnCchOLd6yf7H5seLq1svxf+3ESVpqjEovHbzoa0zrmWIcMn017
	DVYv0Ct+tRAuiFHxHgYAnanDMEEv6ch2O+kkvUUE7rtOOsPbRxVysKtKivcgCcTc92vLYk2cV2S
	L2wvFlk4ZsMBK5YAt7UoPsNLexVsTNc/5hv8Pm2Jn0e42HaGGPi6KAOW0KyO81NAyiJSZA/kmnP
	X1xOU9JdwbFUu0L6vdAmvGSgkuLU
X-Received: by 2002:a05:6214:5a03:b0:924:494d:6c1d with SMTP id 6a1803df08f44-92453389a58mr9468256d6.39.1797476122982;
        Wed, 16 Dec 2026 18:55:22 -0800 (PST)
Received: from [172.17.0.2] ([20.161.46.86])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3959sm33914896d6.10.2026.12.16.18.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:55:22 -0800 (PST)
Message-ID: <6b234f1a.eb52b69a.3af238.c7d4@mx.google.com>
Date: Wed, 16 Dec 2026 18:55:22 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4071515721567666937=="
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
Subject: RE: Bluetooth: btintel_pcie: Add TOP silent reset
In-Reply-To: <20261217023321.504760-2-luiz.dentz@gmail.com>
References: <20261217023321.504760-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4071515721567666937==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: drivers/bluetooth/btintel_pcie.c:101
error: drivers/bluetooth/btintel_pcie.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============4071515721567666937==--
