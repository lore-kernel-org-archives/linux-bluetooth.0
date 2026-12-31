Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708997;
	b=W4uSTfP4QZlzxjlDHq6rp6r3Wi+HsckXc/abUv6BsksS26muz/DyOwj3xg6u1rixpLMb
	 S9Z8SS8Jk2ukJ6WHZqKN4U9xSW1QLY3RZSf1sZMwI/sVJERarROOo6srvv4kOG0pLamiY
	 LkwCJq5TkdnWZw7A0MJhXW5XPAJsvppkss6xv6i8wZJKZ2UsKCAQMR7PXqB3ZUl5CuQ9z
	 Xx5we/wA4VuSYrC/5uz0fb9ZTGtIlYgeLflOG/fme+XcPP3WDX85EK+EhBkaW96Eu1Woe
	 hEY0T6WDTriYamBlsALQASwjM+NBhJn47WrhnKT1lbGKi87Ncjf5fBiido35V69jf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=boP2Z9E4UEg72auClcNlDrIgoHWLpD6S78naItWGyw4=;
	b=t6h/sxfFcHZbmJ1d+3H2QBssUYZ47Pxeo7zDoLELMLoD4UfI4QQz7LJ13Vwfq1RcEu/q
	 TuUUb50OzzMiigZtv57PZxiwAEIEnOFWBx02/PTWA/dJJrt4/ZM7cSQ5QIBz2H9drHtci
	 JANZ43QBCeWjUy8xfoGR1zJm4pCmd+rhEe02+DJSOn/bwaWVW867acgyPRAoCB46Sosxa
	 VJnq/ESVzUeeDuxmBAP7y1LKJG8yzMFZEfzfrSL3ZrAglluXxZRPaDbuSQs1h0jjSopzZ
	 oC6VuxOKCz0OhlbWGlwbz+BcWZAecPPvY5c9hUtOEJbTyMsXivOJfagfcyWmvgw6/Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nF2Fmo0r;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E05606A684
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 09:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E05606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nF2Fmo0r
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4911df1e196so4126948fac.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 01:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798708995; x=1799313795; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=boP2Z9E4UEg72auClcNlDrIgoHWLpD6S78naItWGyw4=;
        b=nF2Fmo0r7yAt81wST5NTcxFnfhR9+crR3cSNM1R6RDo17oPlr/cW3ATImsHNKcDnf0
         ZoVnLn2m+qXx8Yt0tbygg/KleeSR+UyfuqXhD/JeJUUlum30QVPo1bl6THJV0qU2EBqU
         2rUTaJSYw5oGgchA/TIG64NbVekE25FO253SS0M31iQCXVWmdb2iGG0GItCBMwctOLyr
         RMIv1GL/IFkKPwkOSPiqz+RIFbLCtK1fuqTY+nZze9aPnaKHUAs1VYBOParXcD5OrTKF
         QJ31vlTpTVVSpicVtX7TqjcRaQy5C8uA7+ofPvpW1qCWCKs/epKx4GYNlpCgH9udjAE/
         xpIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708995; x=1799313795;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=boP2Z9E4UEg72auClcNlDrIgoHWLpD6S78naItWGyw4=;
        b=AuQFz/HIRCdDbspqKMc1Y+6mdUKooIdSOvQqsUGCjivm3rXc/LfC79mjTrmB9RTPTt
         /mwQPU7U5B13YyWcYjjqBSnQotaAd0r7wIcNqXbLur66W7udBJmLwuWI0G/NiL6jSQly
         n/gCHg5eCKacBSfhb2geohs6pdgLfY3zULZLsAedZhIB4/XkVxnVIB7EUfy9cb4jwl44
         eJXsJMn98QndADsmfzvVhErZFzTrJNdv0miSdeUpYJ9XpJnSHVElOgRBjGiow3HT75Do
         g8paX4iRXWZveJNTzeVrLHxVODm7pDfapnb0PE0c+Xy3auU8cOaw5OLzRHD9ojzE8Sl6
         MEOg==
X-Gm-Message-State: AB4q+uEz2ls4Jr/1afKIrhu5FdGCuJOEXVpWQLL7OtLVe6sFPPABOfaZ
	KysxV6ok6b6uDLux+E8TwdznWay1K+ypxVT7Ti4ShcSzJyqYVajwWVmqRE3g8A==
X-Gm-Gg: AZFdTZcsEmpzo8+c23MtKM7mufO1MyhFj0rJzVzQ2/V5iNJ710j2ALbkWBCl3d1gCAd
	JSdgtJ6vr92/xhdMfxAlzT7XlwgJAJhXnurQee7lXah7NWHP5PWI9RJYdl0HcyCI7joYMwXz1KZ
	dr6Ob0lo34on5uAWBOLx8pmWr8rZrdyUQbwyJTplWRgWPXqu2sClvCqNrb0qH2RplIrAJ4DLsXT
	mLfvFEoSOVAOdCkO/KboHJR8UY4C9BOJVlRhIrq9Roqp1AF6l3TKtyVFsNaj5+vS6dFxSw4dEfK
	KB6FGBX3s9OU4GKQtM16KvRuv9jS84eHMj2mlyesfIjcgpKt7Kyx6Zk+k4Of98wT+qfQ294c2Ie
	iF3igZXgHCenEqp/EYzjNakZ/fDMezsBll5g0b7u1lhs6Ve9yIluLQdfnOPb2+LLdRooOiwU5gl
	ZNGVdU2ExZVTufLyX2G+33abQpa+hiaDCOLpwaCs3VbgA99HFjndFx9kiry8/yny5NRVTBwzsXr
	icdKkXFboJrCQulom0s/z/5tx/gS48jgqExrLnyKu1clgb7WBk+pK/HV3mdHD9EdJf064/9ybqV
	hH16d0s=
X-Received: by 2002:a05:6870:c254:b0:527:b82a:c4a5 with SMTP id 586e51a60fabf-527b82b0072mr15934719fac.40.1798708995403;
        Thu, 31 Dec 2026 01:23:15 -0800 (PST)
Received: from [172.17.0.2] ([20.64.24.250])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm19874648fac.17.2026.12.31.01.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:23:14 -0800 (PST)
Message-ID: <6b361f02.32b04301.123a9f.f8cd@mx.google.com>
Date: Thu, 31 Dec 2026 01:23:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5656219213550260157=="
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
To: linux-bluetooth@vger.kernel.org, 294305068@qq.com
Subject: RE: [BlueZ] shared/att: Fix wrong free() in bt_att_register_exchange
In-Reply-To: <tencent_5A0EB6B966012ADB651B5D6D25D4A5D04A08@qq.com>
References: <tencent_5A0EB6B966012ADB651B5D6D25D4A5D04A08@qq.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5656219213550260157==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1257619/

---Test result---

Test Summary:
CheckPatch                    PASS      0.32 seconds
GitLint                       PASS      0.24 seconds
BuildEll                      PASS      14.38 seconds
BluezMake                     PASS      195.75 seconds
MakeCheck                     PASS      0.76 seconds
MakeDistcheck                 PASS      108.57 seconds
CheckValgrind                 PASS      109.31 seconds
CheckSmatch                   PASS      204.52 seconds
bluezmakeextell               PASS      72.74 seconds
TestFunctional                PASS      1545.34 seconds
IncrementalBuild              PASS      208.51 seconds
ScanBuild                     PASS      725.85 seconds



https://github.com/bluez/bluez/pull/3120

---
Regards,
Linux Bluetooth


--===============5656219213550260157==--
