Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700737;
	b=bxdK4r4eQpqd7ZnBoXky87d2A/o5KGpqmc8zKg15TEb5TnzG9H8oreVc2B7rcJzof5uD
	 BLExgd9CFgNa5PymmyOty/7285joas55SJ+kaCc+8Fqkq3yP0Xkwl15K3YcipRfqfRkdf
	 Zh4ZuCutL4oot06NUr/GpNnAfYYbiV2ysZtXs5PX2SumJGilYcK84mRKF2ugZJBBX++0A
	 wqkGB0aAIkzfgjn/5nVDs5+87ReUI0efqUlyHIWb6pX4PGGGbP8MoQY69djjuEWWg03Oj
	 d8vJ3zhkmL0KRbSuPzdFqWywGemY+ncnISSOGZVqBVDXumX8HOMbN5KcJbzsMTvkYAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=VcJ6HTnaxT46urLLnVyy6sNI6f1dRmQUolwU89pjYTs=;
	b=W9oKiaICOUqJsNuDJMxqKTTR5QDGBTTgaqSrbI57noKNPKE+fY6GXqmgowR6oxQSsP88
	 BWiscEJg0B/ZI5kPN29roeYCH0LbpHa0ZMZ4U6FfA5cKQ/8xDNbElKz9aXOD6dJGo/bUp
	 ijKz7XUBo1X1FHyjUIhpVtz5bKnhZneWIo9m+KF0utZgFJaDDnzvUSF96Iy2tkKkyOCVa
	 YH0WQtYYzrm0KNzyp47wxifV6wiCW9knXjWDvrQxE6cv7vCZwB/iUYThsW2k9SkUmbfuI
	 K8BtRqXnY1xiL4bM0OiT1Yns4tmUz7TLCSeT7Zy4t+8aG22bMmCSJ5ZsBi0R647WsHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXLcY0cJ;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3DC606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 17:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E3DC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXLcY0cJ
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-585faccec3dso158223b6e.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 09:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700736; x=1798305536; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VcJ6HTnaxT46urLLnVyy6sNI6f1dRmQUolwU89pjYTs=;
        b=qXLcY0cJEWwp77Xq063d0wLogLo5xq1ECoQXH+V0HRPEmkzPkogwgAqU+lyX1oZWzd
         GTHwOWMP+iIqWmnaJMJtoJAtun8COvwVIju2MFcIFQwA6Tpvs6UYPat9LVWM2zZgsdUx
         j4sMhNUQGGTns2FiNVIvkb8lpUCMtp01uV4yebPuDT+xwZ+hVXMFaiLC+cUXiUu7a6j3
         EH6jux5myrxtrX7jAbc4spocHt5VZ6khdwqR3/29Kr/Sh5um3s5Bw5cih4L8e/va4pwq
         /jBqRXtjRR6uYb1hDdTkQgg4NTg9PzoPei66eKidHnYc24xJXHWeobSPdwyg3Hz6JceA
         YgVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700736; x=1798305536;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VcJ6HTnaxT46urLLnVyy6sNI6f1dRmQUolwU89pjYTs=;
        b=Ybjeqck/2Lj+SSv2/VlLtfbdUfvwmrEyHALhCSxGcbCzttkjTY9Zm7NR8qqPw5w8/P
         EqOqsZdI5CFshZIzGaO/1QXNVIy5Bmol0O6mzhxmM2JUxq9d/JeGrpznPXP9hh2ZimNB
         ZumoOFLGrUbWZzJgRMd0q2t0ZZjPXkhl94wHGo7vQHCK5qZf1ogUFpQ+EsC4c6IKARCa
         Km/G5mZc6K05rx5iImhENKtCt0Ut4MSc+W/9lcAEkTHXWDdnj25h/bR+5hxMQYL89OGD
         OuBobS9Ye5tb1gZxGLgRVPtr9gPRpHwPIeGefmmuMwYMSlUcIXMdoFqeLJPstyEU/+7s
         I+7Q==
X-Gm-Message-State: AB4q+uFTy8BM0pA7yXoN0XpBFN+HgDBzikeqakjDZItqLva+O1076Kg7
	qCUCjswO8nnrXphE6vdEc4vM1ubCPGgm9QhKPea4LCLaWSbC+1v0cTCLnnKR2OTl
X-Gm-Gg: AZFdTZcS5jGs4Tnl6ZIMg7oGn0oT3BhCNTSGh7Vi39xYP5UxmHblqPoZbYubbEAsZmD
	LzOgJ8+hyn+r9MMUe94JwUQs7D5yoQ7CA/hwJ645sftJ4oO2wWrCx5223lxS21fmBJ3iXG3XzN0
	biDIuUOJGoqvXLh44paIzO7VB1oRYBX201jMktC4aV/4rfjEuJggkY7FVxyiDQ1C3vSkgcsRt+u
	7S6O4u90FK3T2EZvLEIl7TLmIpmiE7bAMyBr2nALCBORvZ912owMBf3ysBULMJxi8B76cuN0eMm
	Cpb/+olfDosz9AJhED1xnZJ6LqHPWEi8L4qaqKjRJ4ckzkR7qBjCqsMfk5T++wVYTr2QZnh5lbo
	U/IzTk+ePsFcF6TK8ykd3hRdauRp6ylj9UWeR9mxjd54Ri2qBjyJbfKoAVc/rwtsOMXSYra1x0J
	Ng/CTnnoRaLYH+Jm0u9/c+Iet7wHq15Wd3KkGK9qSGUHVWiaJ+r7przq4ryjTyivVvWdNgdMr8a
	MsyW9UnHDvM2Vp7rppMnOOdaMHfL8Wc2GtO3svXd7EydYuTiLlV1zxSyLC6mL8dC5iNIuW/ExhQ
	poOj2v0=
X-Received: by 2002:a05:6808:318a:b0:573:a2a3:b747 with SMTP id 5614622812f47-58542e1a7d5mr2137884b6e.41.1797700736412;
        Sat, 19 Dec 2026 09:18:56 -0800 (PST)
Received: from [172.17.0.2] ([40.119.37.83])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm2527545fac.3.2026.12.19.09.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:18:55 -0800 (PST)
Message-ID: <6b26bc7f.efea58c9.3c482f.56b2@mx.google.com>
Date: Sat, 19 Dec 2026 09:18:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4341253214095514077=="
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
To: linux-bluetooth@vger.kernel.org, jakob1379@gmail.com
Subject: RE: [BlueZ] avdtp: Fix rejected Close dropping A2DP
In-Reply-To: <20261204080044.4151850-1-jakob1379@gmail.com>
References: <20261204080044.4151850-1-jakob1379@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4341253214095514077==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] avdtp: Fix rejected Close dropping A2DP
   Pull Request: https://github.com/bluez/bluez/pull/2979
   Created:      2026-12-04 16:16:15+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4341253214095514077==--
