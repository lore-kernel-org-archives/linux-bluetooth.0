Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081135;
	b=dcaRXn7qIeKqluha4+Y83OaN0nJL4mjygXAjQnH1/TaTYxcpG+TdmeCrKaSAmzFy1T+Q
	 ng0hQgNzfD43d/h9Yog27PdApVF/oTkYTnRFwafLAHKbpD5KdFF3d27Czj9DmZn6tDkeL
	 cMiiETaSdu9+E4JyffGBWsf9hYIAQo8RjRqOjAQiuWeqNg+ho0TOEi9CflUc+lRzej64w
	 s4xqpdoPJJHNfeWdPQz0PRxlYkkMU07tnyHVB9vRPizHyXiX5QYfVFxOE/uLHGzB0aXiB
	 fBJ80AN5ppyOfxFK5ifWuxJqZtAr5aBb6U6g92KULmXnbMxxCpWBjOeORprTfH60h9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=+nG1dHKEtyLmL51RHyh7nGisWU7gOQUavD5ns6n2T78=;
	b=PBGfu04oZZEapch/hWEFZBBuRoGb/cpf5FGSi/lRz/DP4gmTX5ktohx2VRS4V+vu36X3
	 zFtl6k90dGoYMKZDbXmvVkM70sNzYgDlsCksJGDwtCwFsfS6G80OuNbaRqr9RucrWhep1
	 +BV62JhlR0U1ARoumvrZkk81egSDwSy6iYH20mvfh49ePkJlpD+CZXPuOavDJFxpO2txl
	 rLWuad+quStJmvATgW0MDFww1vVpecuxddbBYTgTdzuthp1uH2RPtY9yg1DvFvE5vSJsl
	 2KFPUllDGWhJKUhfRhKkUtoFPe1swsG3G7i+CZNumbxFdjHgKczn14c8SkkTS1mRhvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPQuXpjB;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59F1606A33B
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 02:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59F1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPQuXpjB
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6820ec09248so2188362d50.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 18:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081134; x=1798685934; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+nG1dHKEtyLmL51RHyh7nGisWU7gOQUavD5ns6n2T78=;
        b=wPQuXpjBbCbVVhWXa+c3uDJ3G7NLWyJc0XbMdkqbyf43i/dAE7nw1IAN5D7474b1vd
         Bktwr19qwhDFGxRLDSm1aIdxw1mAWkArlz7UTwKPEbnXmOsmmNUJRS7vI1wj9mkoX3Qp
         llOYcuG4LnsOyeSSwma5LiPX4kPhnSh46YyD9GvzHdT/BnAUzXGrAq7TvhAhMrwfvQTo
         7UPoNwRFL9ZVzBy32KSNDG5mUz5W8rXx8RTELJ8QMAW7fPUONzmLEPwFMpY18pm81ne/
         cNQxn5RiFXqdbaj/OeeUiGc88R+5aqAh0JVyN6j/XiexrxLTMa3I9u0EpT99IMjffSWs
         h0rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081134; x=1798685934;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+nG1dHKEtyLmL51RHyh7nGisWU7gOQUavD5ns6n2T78=;
        b=yJS725DYloSucEK9gfWvBoklIKXFOEw27z65n8JLHMy/VB5wnjaJUnGg3jKO3LhYPi
         6IGv5Prex2CZCgkLf3v7tGJ2LlpUkATan3U5H9cphJ5OJdsRJv0+/yByWXcpCAH+E1ep
         Um6OA0qVSuoQEYHtNjboCRSMrDQaHo5rJawbDnO6zywU/3EFcjQncPB6PpWxGNUEKfsg
         fXbwqBASQvr3FAa3EcDw4TpCmoidTzL9TSpvoPdrh1SJSh10cxyj1Ee90QsbZdq0o1aJ
         6MGJ5Q+oeA+r81asO3QlyXSa08mkLAo1UaUhRFs1xKq6RG9vHvVpa48zMc72EYWSwJfp
         n4UA==
X-Gm-Message-State: AB4q+uHPlwsoQyYRYT7F7XZF4F3iwQ20FsRWkECY7B3Ysaz/D5YibJ+E
	8FodEbidiOxUHrcIkqtJwPSXv0MAM/zqNePvy8kV93rOiz3UALyhBvCcUS4EBw==
X-Gm-Gg: AZFdTZfU04hV2Szj1oyG4L+vYmItcSWCml60SaDJknrpJlrh3B4kcgkrfW7KBHZgfo4
	CsoGvlukTJSpvUxAtuZb6DgQRHac+iDutAjhMem4eD+Nfw3bVQKXHmN+Mp2PPs5Go+N6ypEfPeR
	SIKuPRlrzSssO7R/uVgblMuTLxYbCSr1xquuVAeD4ZbtEg3n5F68dQVNewanBKG1fxhFDXy0/Hu
	Yh4Rc3ojVqar8eAnOC59xHN1jE+OrPyKpMTGkaIBFXpPmFv2W6hSULX89HZHIrdlcrw7IhphU8A
	z5IhJE7r/HKvorus+Xo8P78nG1C4B7XBaxdTsBBgMKD7aO9ytyFUjyTNecOVpuuO+defw/fQMPH
	417dzBLp8VjTsOw+V0RO7VcT+4/Fk+Yo6KB31xxqZTs+nnSW5DvsUWoOzbvh+xaUiHLED74Mm9p
	MiePWjTXMTQUQ4HsVt+Y3hBfmVnLPP+4Mt7eSUjaZ1BW8ncWBJ1EGsdTc9vNk8NrQM1plZO59Ad
	qgZTbRtWgJK0VbDNpUz7UebUCYdqR1zp2NBFzDotiwZQMyD9tU8Nelybs1jsM2d81h9SHlJRJo0
	QA/+fmR0
X-Received: by 2002:a05:690e:1c09:b0:680:acf5:29fc with SMTP id 956f58d0204a3-6820eb6c535mr2653859d50.56.1798081133937;
        Wed, 23 Dec 2026 18:58:53 -0800 (PST)
Received: from [172.17.0.2] ([134.138.41.52])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e9f0865fsm5412707d50.11.2026.12.23.18.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:58:53 -0800 (PST)
Message-ID: <6b2c8a6d.a282f0e9.2c0afc.7227@mx.google.com>
Date: Wed, 23 Dec 2026 18:58:53 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7134517289353450323=="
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
To: linux-bluetooth@vger.kernel.org, soy@txemaleon.com
Subject: RE: Preserve AVRCP across A2DP role changes
In-Reply-To: <179807584231.3673799.13354916749663154525.bluez-v4-1@txemaleon.com>
References: <179807584231.3673799.13354916749663154525.bluez-v4-1@txemaleon.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7134517289353450323==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252684/

---Test result---

Test Summary:
CheckPatch                    PASS      1.52 seconds
GitLint                       PASS      0.97 seconds
BuildEll                      PASS      18.05 seconds
BluezMake                     PASS      272.88 seconds
MakeCheck                     PASS      3.18 seconds
MakeDistcheck                 PASS      138.00 seconds
CheckValgrind                 PASS      146.51 seconds
CheckSmatch                   PASS      248.07 seconds
bluezmakeextell               PASS      90.53 seconds
TestFunctional                PASS      1664.73 seconds
IncrementalBuild              PASS      279.89 seconds
ScanBuild                     PASS      972.52 seconds



https://github.com/bluez/bluez/pull/3096

---
Regards,
Linux Bluetooth


--===============7134517289353450323==--
