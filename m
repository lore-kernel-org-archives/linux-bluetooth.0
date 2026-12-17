Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516745;
	b=rsOb633/mwfPZwPe4SxHcGRVMNwt91GJU+AdqdSUbBp+ZGQNM5SCsvzxwbj+VLu5i3sQ
	 1U74OIPjZ5GQZAMoGjKndt2QZeiKvLS7HlCb2lTL6PVG5KI5GHhdKX7EJPIoph/XXwRwp
	 ICnFIsylBIOqUv/SXKUErT742wDDINPyS4/svgL5tTD3fL/iYRfTcbpi35dtuRaoNFv+Y
	 do3jP+VcG6ypzExamfVr0M+vvd03Q7YTQjcozO4pgRK2ND1Ibl1v7HxeSKtLudv849iUO
	 KV1hQSFwIdOVgmH9nJpln9aZii4TUDjZieQWy6N6GfyLxgod4QzmKwDY29hPuEzDZQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=8AnrUZeOQdsqxJnJp+yyliIer0uVH5MdEhziJ+jBX/o=;
	b=hZU8/CdKV59X4Uck4NFtuLAAblxO6XyNXtWpA2/u8q6JNrOu1TCTuNfeF3gZdl7tNTaN
	 nAPj+sF0hphnBCZuphdloFkZ2CQc5k4yqmjM3pkDTVzcSqBZwE93amWL4YvWiAkPF++bs
	 lA0twXDLai/+M/SQwRBfkUw2wlpkLjKxKCKF2lP605A46HW6V37gylLvZUVlosStqB0g0
	 JNKdzIwhDjP/zMAFBZoeEsJCV2gtadNeq7imRBzLBXPXSDDZuP2/VBge4AqIHrZkDb5X5
	 C9nQEG2yd4FfNo3HGhkeEBKTIeLClux/rZ9/xkKTBZ494VWs3btoiod21y+MqjhXXuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z3iz/u08";
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C06606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 14:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C06606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3iz/u08
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5604077255bso8816281cf.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 06:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516744; x=1798121544; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8AnrUZeOQdsqxJnJp+yyliIer0uVH5MdEhziJ+jBX/o=;
        b=Z3iz/u081woqZts0JVVp6Jy7xDu3GnTPnHAH+RTxfym/LHnWnuPryHeyBdtfZU2Pri
         X1hj2mL1DImv2BuHI/5zisiob7GHpDr1Ux0h9yd6hraVGpJhLdWGNdYzZskdne85s/TP
         m1Rc7ILYT2eeUdmB8uMT7cCfDv6lCAQclhc+X2gi1s10k8hrlJACwAMf/cv0+odY/TG1
         ibVluRQqtJuZdjJI6ohIrxoPQMUv/Z2GboOQr8G1KXUwwDJ524vQWtxi/ldbsmlKikio
         k4FE7OKQmYgd78TDpuDfEWe8J2pC1h9m4+s8q1+24sNvlOQMGpnGaCu4n4bVlfWXuigH
         XOAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516744; x=1798121544;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8AnrUZeOQdsqxJnJp+yyliIer0uVH5MdEhziJ+jBX/o=;
        b=Q33zmhSzv2Vp5Qzehh+aa9+1ZlBg6A7tqHO3uvQR10AN7+xj5hmwXpfDtiX7vnU8Op
         Fk3EYyZVwLEjw85Nfr7Q1Sh6lEp4x656ZRXv/hGAi1Opw72PVswVCd7CyMGiCKcuLkQY
         Z4HxLJpdK6zGkrW8cvIviO/EEz9HF6drnz3IwPq6sNhkY7o4UEaSdBkfszS41QTviXwc
         ZyDMQo/GBuYgfyN/aKBdHzRsU/FXguJVl+PiKMkk3wgV84+kcyn2td56rUBMYhGPxwgM
         4PS2vAK4y7eoNHGIB8gS4GcxdY/8jHEIab0aVR6tUxuK+SGfwPnc7G390M/HRO2KHCQq
         CqGg==
X-Gm-Message-State: AB4q+uExml993M+y/eYch43g26RT63duul5s6aWZLgwalog8jSKl/KeC
	Ht8Xsbnk5GFRO0NHaFGh0YKJH7PBEMjpi1pGlqD4guDoprDyYcBbFcwHZke3sQ==
X-Gm-Gg: AZFdTZcN5ibCgTLcRAXIPTMKmwwP4yTIY+HFm4Cblfpz+NlbDv59mZsxE4bp1rVCzwT
	MqC0YkIQ0NPA+DENhSh7ba+kydUZcaU/zvtm5BIbFaIRWzPaf50UhFUBAmvE6I8WH6reIXEUBtO
	luX8gC+3QnghEcL5ib9VeA7Bb7oa4lq0PHU+Jlrx/R0gy5/+rCRJHejg3arvsE43oHSEc1zsyI7
	6fvCWevuc/N7eufK2CwgHpkPW291jGXrMf0O2m6r5UphlLTIi/6+TpDBjKPn2Y1Gn7FEYLFkJB8
	wt6TK8QwZsgNqv3hffXjErV/Dr/GZOLDMVelCDtBv+Ku2RepdINATj4dIN4vEbzz0X4PhxcSBvk
	MR2DL4H+QEn+jnfATOoheL8uCgg7Jcbxg5s/hw2cChmSPoe1Ml77LAlvEqVWv7jsGoUNaTPRNpt
	i8sq6GO/8e8qY4R9nFWTOiavvVTJurq972TN9Xoa5c3welIMWyjg2tUP9JfUFY3biNVQQXFio/G
	72vv3BxbfUnKi8K7nn6Owb37HUForK8d/TPf8am/aUFnesgny9KL5pBSDj0BOlDLxkI7G9st/2e
	ET1KCToRWQ==
X-Received: by 2002:a05:620a:a8d0:10b0:94c:981a:7431 with SMTP id af79cd13be357-94f12e8aeefmr248093685a.53.1797516744304;
        Thu, 17 Dec 2026 06:12:24 -0800 (PST)
Received: from [172.17.0.2] ([172.172.203.36])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aec5sm422150085a.10.2026.12.17.06.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:12:23 -0800 (PST)
Message-ID: <6b23edc7.a8805e06.114177.657f@mx.google.com>
Date: Thu, 17 Dec 2026 06:12:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4080992250313196911=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,1/3] shared/att: Add bt_att_chan_ref/unref
In-Reply-To: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com>
References: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4080992250313196911==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1246576/

---Test result---

Test Summary:
CheckPatch                    PASS      1.53 seconds
GitLint                       PASS      0.97 seconds
BuildEll                      PASS      20.60 seconds
BluezMake                     PASS      317.01 seconds
MakeCheck                     PASS      15.01 seconds
MakeDistcheck                 PASS      155.55 seconds
CheckValgrind                 PASS      377.16 seconds
CheckSmatch                   PASS      335.97 seconds
bluezmakeextell               PASS      106.44 seconds
TestFunctional                FAIL      1623.07 seconds
IncrementalBuild              PASS      365.26 seconds
ScanBuild                     PASS      1237.42 seconds

Details
##############################
Test: TestFunctional - FAIL
Desc: Run test-functional
Output:
FAIL functional.test_bap::test_bap_unicast_hog[keyboard-voice-hosts19-vm3]: AssertionError: Failed to acquire: org.bluez.Error.NotAuthorized


https://github.com/bluez/bluez/pull/3064

---
Regards,
Linux Bluetooth


--===============4080992250313196911==--
