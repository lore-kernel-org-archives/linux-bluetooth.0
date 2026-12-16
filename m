Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448671;
	b=usfUOWb8zcNwmZ3dDzLVUqVLl+ln+dsOrZI79AfOzK5ropUxH5GtRzUQmt0OZL2yC2+U
	 UbtPa9VX+rjeOkVPnz7kGS6n/SoY6fUh9ugEH8aaJuPJXgOfgj8eDI1lKGl5qBmOYl7VO
	 xtBErrMfoDILQhqYl2lO+vF7mSvL8Z+/jh26uujfmbNOXeCwO61DhW7Kttmwhj15sWvfJ
	 NGgmI9KxNXklQrk9+lTHnEKmUr/WX993RZ4nRjmhsOllYuSt442IdnW+bsJeibllygunw
	 MG4ImJ8rz3igbwq6lTqHvvcAe9pq4Qr8Ym8pu4xGtZ9myV1dIzn9s4I4Y6fVufmT/0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=qFADSgDfvlcmUOXuVelPTHZYZmdrk0ski80shrXcax8=;
	b=myVTT5SJ1QOmTs9u2MB0uSo3AcWEV7PIIaceMg8FeZgSQGGuxCstADDQeaAxYeDvIYm0
	 MxbRJLxmXD7M2IinHpW5jr3nyQ2tdbHEdf/azfFqbwHmwHb8Ilc6DWNeqWS4xrVnLdBPv
	 ApBJx0oYT3C9wJNDWgXemVSq5ZtbrSjetTtgwHp7s4hShG2Zc8xpWtVJK0y3JGTniLk0k
	 RzzxzbofIACCMwlFVw5PaE4Ax4Bjk4ykpwhTU4ZZMde0gwgZainkiNGcBCz5YejKf/JaN
	 EXxuVd2GQKqGvjg9J7GwzCgloNK2h+pdClxrD5o/s4vP/+fKug9sc4c8E0th4sVgNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=caRzqKz8;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9015D606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 19:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9015D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=caRzqKz8
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93a40a9a01aso49437785a.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 11:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448669; x=1798053469; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qFADSgDfvlcmUOXuVelPTHZYZmdrk0ski80shrXcax8=;
        b=caRzqKz84qCzYjZiJSJ0+MlPpClJWeATudHNFrKsJi1kz8/YLY5y5TM/EkRk+ytXLa
         xBtvnmFBF4egXZ1tikJXzqKmMjLPkwED9aqyjdiMNF1kmtEg8JxJXiraQy/ECw9/m++K
         Gih7JovOnjPcCNZ/vRxJnNG7pEIdfSm2ddijDV1l6yvnqjRR4mcg3jfwS4ee+UTUZqFL
         vcZMyXHrMN+mlcfUg1GI2hRiTgaTKECo/pIdpCaYztipF/QHwMJzg6lJdiWq0XmFubi7
         dTqHYXDL7cljZk5gQv/BYnAMonVc1HqfnnTkUUVlsDLQmebk0PLR4oc73jWmx++g1BAh
         ICtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448669; x=1798053469;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qFADSgDfvlcmUOXuVelPTHZYZmdrk0ski80shrXcax8=;
        b=Hhp29SUYzlA9EtB0qgEv17sVK8U4Sm/HtPPsleURS/R8TG1fjPE/0cF3oIXJEK5Tdp
         SsSKrIMDcu8S4Va3o65U05CrpFhFFSHW6/uuFh6A1yO5AJlujXGM3UxA05vuu0ioRDNx
         fQC0NtgHu8UdYvKzKVVK2XUyCcFDYBhltepZgk4RfLkTzNhVo/wue1h5pHqUycUQCHAJ
         2Z2N9oYHuhG7useAY4VW+nknHAy23sZc5jJuLgrNaSVnD4AxBI1IVWFvEBR/2H/gc9S8
         90VJJHt6GRo29PcxpPr2Vlfk6TN3dbqUmPDriClExEW9+FTf7wQZbh6WTWpisRqjSzfG
         2roA==
X-Gm-Message-State: AB4q+uH1SHSm+NWuVGrI1lBYZH4ax3dg1g4JbBF/vMZNksFPLbVw5iGS
	PdqG5QrB1RVENN0v2TTb5wO5h6Hs0ygqhMJnlogrUCp3pgRoO84m4mIqvhIglA==
X-Gm-Gg: AZFdTZde9qYgTngIdDzegFCIDFlrSEljy6UMVJfyaXFBj6idBnGDuwBPoSAEHS0MDyb
	nX4d/nwMeQ3RlBXYvZ/vjrGjCvPY05UIbxBtBi5XLclIwF8I3DpPngWXKJmXZjGrxj/6MKbeT/E
	MiyrWacCul+YRqKTPXXpZZf8KywSRUfV4MR53EUUnk1lYDCqc9rf+hQmA09Z7RdnXDVGR53wxXW
	yOETi9HIGyYJT64zoQjuBrA/5BV3nyy0BNAflhe6jsVipBlM/GLFvtFiDSHuZJFLy2kQvG+e3/w
	jEqDHf3c2lqI0fMIv11neX9DAeWrQEiuagBweeILSZFbUqd8Z0JmJMqhmz4buSFxGTCHaYs47tB
	RwrLBVvUqu4Dn/EJf87iYlcA2QyIQbDWkj7cBpjW1owjcIaAwoQGqktiaFJFwmiW2/mLzwGJANa
	v5lN3KY+PNxCTQpI/yNOinH5MBELhx86t/8xJONHsQhlqigj8yMi8lvS8+TeTuLvHPw48y68Rp3
	tZb2PE6c7Gau/D1MQaMj2RXYuDipH5IE+fxSBOV+OJvzd5+W8XAPl2plKkSKdA/NI1CQrcE1mhX
	Slcux/LLXbK/V3pim5kcJ4iLMU4=
X-Received: by 2002:a05:620a:19a2:b0:94c:b774:a5d7 with SMTP id af79cd13be357-94e6d74044cmr206235385a.26.1797448669175;
        Wed, 16 Dec 2026 11:17:49 -0800 (PST)
Received: from [172.17.0.2] ([20.246.55.1])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb77cc8sm242062485a.27.2026.12.16.11.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:17:48 -0800 (PST)
Message-ID: <6b22e3dc.5179eb23.165103.ba42@mx.google.com>
Date: Wed, 16 Dec 2026 11:17:48 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5933739188211134131=="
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
To: linux-bluetooth@vger.kernel.org, asbjorn@hanafjedle.net
Subject: RE: avrcp: Cover Art in the target role
In-Reply-To: <20261216133826.4013638-2-asbjorn@hanafjedle.net>
References: <20261216133826.4013638-2-asbjorn@hanafjedle.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5933739188211134131==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245467/

---Test result---

Test Summary:
CheckPatch                    PASS      2.91 seconds
GitLint                       PASS      1.52 seconds
BuildEll                      PASS      16.30 seconds
BluezMake                     PASS      237.38 seconds
MakeCheck                     PASS      13.96 seconds
MakeDistcheck                 PASS      120.60 seconds
CheckValgrind                 PASS      288.71 seconds
CheckSmatch                   WARNING   240.83 seconds
bluezmakeextell               PASS      77.79 seconds
TestFunctional                PASS      1375.39 seconds
IncrementalBuild              PASS      276.00 seconds
ScanBuild                     PASS      895.14 seconds

Details
##############################
Test: CheckSmatch - WARNING
Desc: Run smatch tool with source
Output:
src/main.c: note: in included file (through src/device.h):


https://github.com/bluez/bluez/pull/3059

---
Regards,
Linux Bluetooth


--===============5933739188211134131==--
