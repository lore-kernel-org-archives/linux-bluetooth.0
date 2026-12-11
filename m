Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955460;
	b=GHPfHQvH5IaqpEJ6+IrHLCYW7KJLEJ18QT32u5qsWFu+NfKpIPvPbPels5J7/ZGHnQ9T
	 v7PKRIR0N+u98RhFIE7LknEWSZAz9BBBpDwKbXoiyFM4qW3Q9eWAJrmiRzgXi5wExQVBJ
	 Gn829p9gS+WsiQH7iTAWoXOmim8Kq/T2dzVyx0mRka9p2ZQwHbLX5wEcN/wTJ0wTqMts1
	 PZ2+HEgaMCJptEGJzwnQ5opcuvgnvmSKJSPPJ4u2kdpY4GQqoJY2y4xJ8MgtzrHOyBL3F
	 TnKU4OfyndmQBcyG940jp3uf0t0BR1OTTIRxjd7/2IFASp4BP1/YwETaBKekqWpjYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=cWp+nJxXTx+76rXTjrIqVYcGt1+mp7ygpSOmadhmAGo=;
	b=nncxh7YHIEQOOpMMyhtn6Lptg/P94d1N7JF9n/YuM8DhfUAkQwN87Nsgew/ZLHkEZeoY
	 Q/l4BjPIULT4kexLCEWOx7/oRvK8GlSkrHzzES7gObx0MwjAJ8+1GbZVe90lmmZuTcEbJ
	 9RSSRj7YtmUDsyPWtNWJLdpnKqM+g/kc5apvRFHPklSGhevXInmvQbGHMLJjpquwH0D/P
	 y1/I9sr6HqK/Sf12i2kQB5ZkRfC/nwScRr/FtJ4DPt8sL8ZgDxV2rsapuMdP55s95aUq9
	 dfqcpZsIVTs2Z1sYCI7FeW+xtC6yC3CO2MNf8Rf7bcBAQRFGOB+7fcuJI8XmVynEIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HM/5ajF1";
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F29F606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 02:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F29F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HM/5ajF1
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921ddd1c983so4871036d6.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 18:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955459; x=1797560259; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cWp+nJxXTx+76rXTjrIqVYcGt1+mp7ygpSOmadhmAGo=;
        b=HM/5ajF1qzFA/3JxiOhQ5QF63Z7wPqkpqqHeylqqsbSu3rUL7Ut/k+ySbQ07QnXFQD
         D19AzvtUMfEAQFBjKnVWb9XCK8sno0GQ7TV+8Ib41h7xby/WCWQsXnaWh0dmYAjAWkUd
         6AeT4wCt2X6a7UKnEElSJ0W3ItVqut1vIp+EChh1/t7bRY8xUHl6oXIdkE7mXWnUwIHf
         GCyiNzFxtXR128jYto8qKF8N8MkzAkAxOn/hV6UxKDUTq48depe+OFUmX9jYDYK0HhYX
         /nJMidwFQQ1oiJtSBAFL5THyUDde5JQVn+MFLTxtPsA8hCjvBPQti52FuhGa6wc3XbWF
         oerQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955459; x=1797560259;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cWp+nJxXTx+76rXTjrIqVYcGt1+mp7ygpSOmadhmAGo=;
        b=Fz1cC9xfyDpZMZgbNawxQfl15pc03w1h3dwnSLUVhZmARCr4yyWu8/aTdhX2tqGhQL
         /utGfPkVBLqF0h3azGBaIVAyjtFFruYiSojlSNn8f+2XVI8dLl5JCrANf+68QlehWaVy
         no8eDSsN7DHku+zg4MuYwB5ycwgZZSP+8dpwLtEy6i4d9JLcx+CyoFSQPdaTXkCTObc4
         Wsf8M/fmiMqGK1GZX2z2dOKnrG3nv8bgPgW6tsW5+drXnTOmNisg73XaGek8e2smC+fF
         g80B6IFuIkJu07rQHNkbnTg/4VTXsm1DAxzwwb3mSY6YtiH7bbYWDCJ5k9rI/8KOp2e3
         z6cA==
X-Gm-Message-State: AB4q+uHcH7oL72n00pt06w5J6wxgSGneZ5OKrcRkvd+UNcCh2QsWxQ6A
	HOaadCreZCr9+xxbag1k6ASOZX3J3oKxWIYH8punbGguQinC4mspdxuPi4iAtvaV
X-Gm-Gg: AZFdTZeGrUEtYeQr8M0LeQz4sRbh8v8x1G3K3p80mE0E8UtxALEEik3q8PEvJnUiliA
	SuNIOzQ/N/KEtifqZpY/jfnvObF/fjBPE6N+IY4CEmsIRGVYVkBZvxUKw1RDdhI3h2Q3QCwpfmO
	lAefniXIfA3I3taLkx4s49Wbmtg6pIE+FkW3I/6JaR/JuuOnE4l0vo2fwZwbtF2K1WQBGN7Y6vW
	Oxy3a+HeMGcBJrDulRVQM3UYIa+HFM2rkV8yTjGyCm6D/pT+/KIoQj/R9YOtO0PA5dvJTqUazoJ
	JlIWzSGWoAygXTN/bGG0e4TIGkiLZf7dwlQT+/wz4/6RdJTG9OpA8nrHOKeXbhxK0cq7FnA3j9W
	4rvUwNwcCcIYKtdiBUYKA8L6X7Cbrla8kYruwRWW94qwBJlT+/W5aGHMv9d/UXyHX+JZIR+c5Qk
	t6jvfrt/J5jAlSKVAMVTBh/JLci7JXoS4IpF/ZWtdfJICIIinNMy78bljWz1uDPx1GoBpS0CtzX
	cFgFbsNDp7VUhlAqMMCDfZeF7akvSEJDILKc90DkVISLuZNbG3iL5LjzEMZr6uC
X-Received: by 2002:a05:6214:2402:b0:921:d494:4a96 with SMTP id 6a1803df08f44-923e57272f4mr15563966d6.14.1796955459197;
        Thu, 10 Dec 2026 18:17:39 -0800 (PST)
Received: from [172.17.0.2] ([135.119.237.66])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f144c4sm9393096d6.40.2026.12.10.18.17.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:17:38 -0800 (PST)
Message-ID: <6b1b5d42.8d4db4dd.193d39.aad3@mx.google.com>
Date: Thu, 10 Dec 2026 18:17:38 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7298392766721098485=="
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
To: linux-bluetooth@vger.kernel.org, js.shirin@gmail.com
Subject: RE: [BlueZ] policy: Keep AVRCP connected while either A2DP role is connected
In-Reply-To: <20261210105654.51212-1-js.shirin@gmail.com>
References: <20261210105654.51212-1-js.shirin@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7298392766721098485==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238162/

---Test result---

Test Summary:
CheckPatch                    PASS      0.47 seconds
GitLint                       PASS      0.32 seconds
BuildEll                      PASS      20.33 seconds
BluezMake                     PASS      311.08 seconds
CheckSmatch                   PASS      320.16 seconds
bluezmakeextell               PASS      100.60 seconds
TestFunctional                PASS      1242.68 seconds
IncrementalBuild              PASS      311.44 seconds
ScanBuild                     PASS      1196.06 seconds



https://github.com/bluez/bluez/pull/3021

---
Regards,
Linux Bluetooth


--===============7298392766721098485==--
