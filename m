Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006622;
	b=kkx65L6kdLzShVg2k4b8N1bbS769F73B2ouAxq6UK8XJAnpGHxbzQrgdUBJlQq+TGMxM
	 qbmkEnxhAEyLDxrD77e3j6x2ibNRMUWtUzlxs8R9PlpWxUnp/D6/d/71U6vf7i963Gy1r
	 zQ+S5uInbx5YtXnbA5CFLjBrFEOXtT28vZN8Qid+/yBLUgPEviuKdHg6WHO5pVRCsYEeZ
	 XrbvLGN2Oqf1N8nmGSQRhOeQytpCJ8fV8rPcYiFyd2S3EhwCmYcq7OOwmq+5dJpINUWi+
	 yT4KAVSGsSAT4OJJ7wa6MPLOFHbYY9hxetPRU3YsgGw6OrBDZofMca0zMQo6DsyZLyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=RXBsYBbvFuCm/B2WgEfRlfumulJbqaLbJPCje24sIqU=;
	b=yG/JCT6AQ15NqUEvnqgyGsE2Wja7XpXlaPk/3lkSOAfm/kZP0aUxhYhWzjRAsg81TLQ5
	 7srQCNgqOdp0OlYuGRzHYYjQPTJV/PlObjUaOltqfdI1LY6OA19GphNRdCcw48DH8wMP9
	 GiuNpRE1IhbOejV5ptyz0WtCrhp9JzcRmM0esjbvDBLzkSfNv/+xRyMv/7PY9b/mbWYca
	 2gUhe2nK5KaTctC/BIN67bVfD202kZ4Ijx8J+GCP4zJj3sfMOv1UYEIyMFwNuvwSZue2L
	 3aPR54tKfp1DQye6j9lLKrsDuLfempBpTF4iOglIgBYk7npb0AyQBS/jVY/8QddGXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7LrY5Cw;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CB5606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v7LrY5Cw
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-949680e6d82so113289285a.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006621; x=1797611421; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RXBsYBbvFuCm/B2WgEfRlfumulJbqaLbJPCje24sIqU=;
        b=v7LrY5Cw8LtG1F08gwmso2givwhbdcD5NhzzOzCW6OVBBjbTpIws0btw2SBgdKfaxz
         J4zqfYN3J6Ols7NPbls2XMSovnBdK7IIvGlK7DQkwswEIPuIm3kEyYmVY7vMEmnFOwZa
         UUy11JNw3Av43JFrN2fPC+ZVsjyVYBIG3uzPt0zyzVq2IunUklr9sAdifxVkx0+NXDuV
         ysC7tyBmICjrWxdJmNbdb4tlIu7U19mQrtzab41D44kAFJktbAmUZCpxb/bX1zjT/jeU
         zotLnuKM3aa7mC6J68rnu+tWt/FJWYJBRUXvgwqtmtMKBpic+rhsQToRPz3Bg3Fsp87+
         Tacw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006621; x=1797611421;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RXBsYBbvFuCm/B2WgEfRlfumulJbqaLbJPCje24sIqU=;
        b=yDcsP4YmL7n3w+ByWPXm8LtpKSVOR+FPd4a8YiHkghD025zwN4bDf7qPzMNPFmdIqG
         ByH/MrpbbBUj/dQKgKbONFGgyjGFEEeWtnjAjEpaTGj07y4O+CEE3Yiy4mGiftL1FQ3d
         qE8GYx1H931RzRXcc1O747X6Ts9qSvrGwS+nYT/B08+rXXhHS4ffbVXEBTGO+C4vhvsI
         Z6I2/qCvOCsPGoOM+HWStq0BiZ98MLpTjEYUjc1LwsT0kiAWOOpQlc1kc+2Xvv9JkvSF
         Nbg6fjt6GzbIwXuRlKAejC6ETtHN79YRysE0vnLX77w1bfsQkQsIuEnwKB6Smoe8loPp
         lKtw==
X-Gm-Message-State: APuU4Z+oWKsvm0vj8vhTMxjdXNWAbMtxacVq59EaixHI8XS6qtbSIYms
	8JkaUwRkwpRa17H/TNtABH519LiYYoBHm7B4wSvOgYsU2L9xVEXIE2YiUcco5JqE
X-Gm-Gg: AZFdTZe5oqt+JOLuAz34gEsi24+gpVM0I6kDD1ylJPYsWLmKEHqQQLsNaRAoSjlSU0u
	q98QgFBsKJDRRvHej1TzQdvsBIztQ6lmZP+v25Tf5tVXbRTasn47JeZDX8HX8WZFv6bYjkV1d5B
	HN0ZrHpVQI4VqdFRooBdgR7ItpezA6vMZqsBCS8G4pcvQQjqFWCPfFZIlPDupsSEv4hyXI6p+ib
	/ZhgSm7WrSTbn6Q3rCmutIUQdDoH5cNsPz5L07BRsXrt4nu2Y0/Elx6aDoTaVqk+40TCFMrIXQA
	zPFdXJtdhjImXPRSmuNO0fPFZ8OEt+x3g0jaORnt9qy7rs2vrVqfbOSDc4QiKcVSFz2HEsrfV9P
	t+OOtueALSleIjrZEWH00Tue0n4ejDZYtPbCGhyohsfA8JK0cc0PsI9ArY8L3iZQMi/bSJZ+Tyc
	0cldogZaPVGe+ElSNgHHP4Jtgh7fb6s55gnutHO/cRSakibhOx+h5HDn9N9rvqcPgvNJS8UV0Yn
	CRj90i4Bum3WkE1jwhRR0u6zHCnTEHfmWgJvDp9gez0DL9vjeb+A2ffniO/ig==
X-Received: by 2002:a05:620a:4614:b0:947:832b:5527 with SMTP id af79cd13be357-94ae6dfd56amr465055685a.42.1797006620670;
        Fri, 11 Dec 2026 08:30:20 -0800 (PST)
Received: from [172.17.0.2] ([57.151.88.24])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c17d25sm272979985a.27.2026.12.11.08.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:30:20 -0800 (PST)
Message-ID: <6b1c251c.5179eb23.28e636.7003@mx.google.com>
Date: Fri, 11 Dec 2026 08:30:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7625879728789851510=="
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
To: linux-bluetooth@vger.kernel.org, kaichuan.hsieh@canonical.com
Subject: RE: [BlueZ,v2,1/3] mpris-proxy: Fix possible crash
In-Reply-To: <20261126064759.95429-2-kaichuan.hsieh@canonical.com>
References: <20261126064759.95429-2-kaichuan.hsieh@canonical.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7625879728789851510==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v2,1/3] mpris-proxy: Fix possible crash
   Pull Request: https://github.com/bluez/bluez/pull/2932
   Created:      2026-11-26 14:19:36+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============7625879728789851510==--
