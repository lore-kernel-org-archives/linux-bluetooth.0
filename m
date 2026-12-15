Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352259;
	b=drFt7lx1CSnrYNqI6BB7kNKtzXnwnYwKqXla3d3g3BUlmJEBqT0tA3eajYQtVBEa9QmI
	 AE1h0KLsz/e3smUlg9kYW6Z3qyaEvq5A8uhVRjdF31FtDvFPzNTJOl5jc7q7Pnq3A95B0
	 UZV0dMZtxC9WNISNeTpJUe82hJxhtEezuw2uIStVvSqNnconGlRTy+NxXCAdRoJQ6R6Xy
	 nRTeD69C6th9+spLwW3ECFnpxfDeEQZ29Dzksd6khf7VzhH3MEfLlomlpHHMeJLW6p6gh
	 CFJEgX97dIH1HAdhGucV5odTUjD4QYdZat2RrdWqYKIqgzILQVK2RDWCkVDAPSaZQ6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=6xC64id2TiKSupDQ9/MLvgAENVnlYeoFhGCnB6C9vK4=;
	b=PXMxRFmii3ZU7W5EjQgJiXLBNOcw3Vp+4cJ3kOES0l6KubR3LG1Gs5OWe1JB1aw5xA6M
	 a/o4ygQpVaVy/hNKmvHN8HXd1CHkqhMoR19Mi0bEQB/rWu42phDo1O/SKng7bIpbY44lp
	 88oATflNV3idI+7YqUhoJM2MQ+rKT5fLsPKdMrBSG3JiuNeKMK6A9UZHDgJXyZrYJS7EI
	 W+Xs1cnjipiTX8+JMeyLVuoGZNMAoep0X7MzCHBS36uB2gfo+v38eYJI8YJefV5UT/qHS
	 5lfgQOtHJ4OfHgAxQI2LYiZbKARfMQTqEzwGnlkO37w30b8hAVbV1O9ceCgY4uTMFmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I/dsNxCj";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC81606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 16:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC81606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I/dsNxCj
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so600072a91.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 08:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352259; x=1797957059; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6xC64id2TiKSupDQ9/MLvgAENVnlYeoFhGCnB6C9vK4=;
        b=I/dsNxCj19fakKY9ZIC6G56sW3JLnTpOHgW8hghjCFDSdNfy9vjn2S9eF2ZMJQULEU
         K6GM4sNqv7TZd3joqNWNdfb4XSAh4sZuabhG1FxHmg2WnFHvOR3qTlSIe9noOE8cCync
         p6RpppYecBU9fw6dI3Tq4GbkKtPMB1WPLJ8YuSIb23vT7ttheEgKRvaYOAnlbrtzHfsI
         UubP8CJg/TJbcHRD8jVhPvmjm2klctjRZkDPGAFKy7fB1rgZpmiWatut0AwRc+85lP1g
         bd2L6ZlQw3Rq7SYVOW2qGhDYbjGUrmLzjXlhz9O524UidN3XjHSYLBTUKAZkMzAlXLo/
         qT3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352259; x=1797957059;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6xC64id2TiKSupDQ9/MLvgAENVnlYeoFhGCnB6C9vK4=;
        b=1coBUqIDA9+1YGPwEkeJ2zaDg4SEySZGHCDJdht4FPSn1e/cVXFRbanMEvAu6I0nsv
         /yhlAWQgdJcj2IPguRBTycsN06qMCiyLRK+EC/pqj1kxVti17Rd29TpbLlV4ran/Ft7R
         W2ciQuTSW0JbxLGziZV6mHRACoxc+DPkSalec2pHoPD5N+iuXVm1bhHrWTueA+JhbgsO
         HGzFU4OmIDYfGdcBSghKGLOXz2iBcxsTTl8TW/57TyCA6NAkf1gtjoL7Cyn4GBLa+XZ8
         9g4GYGiXjkypfjExFIFSVRTy25sp0YOVvD6KNxC0cNpX97UiAlUPIy5wusAF7uFttaiv
         Wq8A==
X-Gm-Message-State: AB4q+uHDoNkov/JzV5UDo8lbu1bqH2/luJ1JmyY5vbYXLc0jbpGH1Fs3
	rjz2Y/1rQ3q1wH1ih8r7HXHrFGqGQgsgXNiM8ngwt+E+xaUcOt+vXYg4KEYGmw==
X-Gm-Gg: AZFdTZcn7LN2X6Qe6V0OyigkuQFfyl2RwyRhdoeUU3oaC4OYdQwHdvQY3HrXq9L4LSl
	4RQExlPZ/OEbcsvc8hfIMnT06FGyPdJqUgjx0kYQO0FfvZO3YhuPdTqgF1jXEIpOYbejmGLS2q7
	NZ4HHAOCs/ImkwRsbAANWl+wYeVupOcVm0KOdxzeXOQGRGF4jCsmk7uMaMIzays3WsovSW99k0F
	7ztBTnK21popjjiQLMG71P4F0Nwmf2QGsUgobt6hQRWgnWLdHW3ycli1InFEnxQbhGyFkXobG77
	Tq85QiXauWNJxDvR1K/9EDbwLztxPoWhps4JLhuHx+VgbAQrTEszUkTcW2Wcdb8nCU2qQO+7AAm
	AeXdm59ervCEVRWdyHYbQxhTZu/vEGV7U8W9uhcE6IvaZUKXQ/Ij8f7yGD4dw0suM+MpThAQ8d1
	9uvARCSTxsVTbo3oAmme6LV7IIDf5/oHVQlS08W/o7GGUm9TA9UNbTfdDicohPGRG/tT481E2KE
	ap4bAHNIdcnIUyADHfAJDu2iKzIpmQc4PZxL+2z9G5HafzD0ZUVM9ML0qApLh8sbf9165YWQrAp
	LTcPwY/fqCNE3gXS0NM3hgFWBK2/O6d5QLcX3cRsFg==
X-Received: by 2002:a17:90b:4e8c:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b945e36298mr118644a91.0.1797352258667;
        Tue, 15 Dec 2026 08:30:58 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-145.us-west-2.compute.amazonaws.com. [3.42.157.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm4671970a91.3.2026.12.15.08.30.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:58 -0800 (PST)
Message-ID: <6b216b42.fed153f1.2388ac.b19c@mx.google.com>
Date: Tue, 15 Dec 2026 08:30:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8218012536004112097=="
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
To: linux-bluetooth@vger.kernel.org, k.samburskiy@omp.ru
Subject: RE: Fix BlueZ build with HFP-HF support disabled
In-Reply-To: <20261215130344.202165-2-k.samburskiy@omp.ru>
References: <20261215130344.202165-2-k.samburskiy@omp.ru>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8218012536004112097==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1244202/

---Test result---

Test Summary:
CheckPatch                    PASS      0.21 seconds
GitLint                       PASS      0.15 seconds
BuildEll                      PASS      13.56 seconds
BluezMake                     PASS      206.70 seconds
MakeCheck                     PASS      3.29 seconds
MakeDistcheck                 PASS      106.27 seconds
CheckValgrind                 PASS      107.52 seconds
CheckSmatch                   PASS      185.31 seconds
bluezmakeextell               PASS      66.50 seconds
TestFunctional                PASS      1264.85 seconds
IncrementalBuild              PASS      208.90 seconds
ScanBuild                     PASS      703.14 seconds



https://github.com/bluez/bluez/pull/3054

---
Regards,
Linux Bluetooth


--===============8218012536004112097==--
