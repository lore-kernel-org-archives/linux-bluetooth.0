Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061802;
	b=X7Yh7NsI8GeLdDh3YaIXgFTBKlJKb2M4zgJDIopWUbV89qAUtPOsT9aDvi8Ni+ec7laD
	 hdZ/imB0REIwgYUG91lvgPQw4g8z5G1WFmUSedGdA3WEhysgAsQ+h1sUPvblwYpXV88Fh
	 4OI6k6nvJHNoZweEar5VT5Buydf/j149H0wCtq98yVE6CZ++Vyqkhifz0l6KD4hP9E+JW
	 HAE/IgGzdmcfEpAIKTIEXFmVaidHGq4WMObMqwGoA7TmF7goRPsA2aH5ifmgUrOdVJrl4
	 xf5oY9TwbGTEgu7/WowBaZAR1HqCyxfJNta6/xD0Zp7a2x1lpAqK+/fp7yQIbpaYWKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=JsM93urkBw0Qnk4qoZPwGdFnf12tLR0z2mUqFjPZcAQ=;
	b=bHzramWhEERZfno+fJazrsDW5NAJWW49p6kITIDvxGK+gAm47d3Rm6w3IG4yLa9/0o1w
	 0kPWaYu29VEpV388Nxd9PuA9oY9lyyZeTicOX+NNzXWVNgIaaiFQWFXLPZboE6b/P3DOD
	 ZwE1Na5KInIX+/8TAy8wV17jUWO6nW3va00ziL7Kc01iNmIHGbRIf2g/1BpPh+c1LakVu
	 ccge6C5blDK2QMs0FXMPxMCKslgAcXRmyZpGdY6+YpLcpjpGl8bQnZpmbhS1AsQMWDRKl
	 xjohgC5A3/trLf5Itdxpq/OUGD8hAmY77mb4ADMdosqf8PF+Z7Xnn9yiHOn3S/aydQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enwg2ssw;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99595606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 21:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99595606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enwg2ssw
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866744e30b7so1248402a34.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 13:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798061800; x=1798666600; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JsM93urkBw0Qnk4qoZPwGdFnf12tLR0z2mUqFjPZcAQ=;
        b=enwg2sswJxwYtk6KoIQrSMDm+H4NS+T7GqPB4LqVEw6Jt75iNjNshCzEvBD4Kk2ZZ/
         4mF20BfB08Rjy6jgL3eCqNJg4xuyrBTYYHLCe8xwqyN7SwOVlVxItvRzP20m9xO12Zcx
         aZnNicFmQHQ3EEPNoDuAtkX+KnGi6X6Lsi/Y23gM4DBaMrpfMWLhvqjXGseFY/bfdR+I
         ZJN+CDD/qjU8cgSZqZ6Yn8knaiu0ZmMGloxrC5sDc07lfRIp0+PLqrPKserc3nLMRvcp
         VN5Ic0uspEiWQ+f78XQJx1KDixi5HYKY7/4gGYOPAJNfkn2gVozO+Ag/MLRQfyf+fwMS
         hK1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798061800; x=1798666600;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JsM93urkBw0Qnk4qoZPwGdFnf12tLR0z2mUqFjPZcAQ=;
        b=rukGrelxs1wl2nE5Z8aRVjSBa4t/fHZiAe91LD8XmzJcVyXIo6UaHKLR9xEU97Lhee
         C6MQeWX5iaGH/ZQb3TzpJbrBtObagUWKI0/KjF1morH2jk1Qk+yD0Sx6m8hX0VspQuu+
         JbXw4QWU8IeEFqMTh3+RWMyXNwwQjpjdzeJDmH8GDBSTVAwrK3Bqx5x3X7txKYEN4IRu
         6nIAX4I/6nBM6j72tKZh9r9KQHjzrGhLWE4ZIZHlsXMcgiSobYIBOVGsOesrwm3hKC82
         Ob1+OBcwgsnhKMKzdJ+JdIF+Cux76GmCsgd8XjlDvWRMg+AIlDQueOjRTLOKdNxs6/60
         PyRw==
X-Gm-Message-State: AB4q+uGFEVEGfk7VPf5sbSTojnlLmWADHv+umKlPkdvoUKpyj3+Aowg3
	m7bPwZp71sBz7ulkYXwNH5anFmd6NX2vOcIbFjagElkKoN8BWSQyx1Nt0+8+Vblw
X-Gm-Gg: AZFdTZcfzi2NXXPd3Sk9Ssc7Z87reV9BUsetbD39gxNFcyk1faUQxgKFmTQr9Yx1ziY
	yYrWqWELelgw1Cp+pH0YwSV26gHI0Y4pK5hJ8Wdr25P7vUh3el0xbe3adfjhpnOuNLOI8u2Rpzv
	ojVYlOyipKpzR4zPiLHoXc8iff2mpGZ0cYjbx6w36iEiD8GhlGedvHQO+ClIWc53DtHZMmILYrv
	Qb9MwYeIhVZt9baQ40P7tghC4lnCTRjSNcTlhEQaIbC7qVxOVMXbHDvckbCDKfpoGMlKBk7mj5s
	WY183OHR1kRAYjtQi5lB7av2pD/tdUDWRp/ukt39hrvw348JpcLcdza02uE/svGCJ6z+c2GdBv5
	dI4GelMZa5EMOygOvYh/uCPpuaAkrVcbhHqtutqRq7wW/Qp8iSjPHQiWa997eUFab9/o/pJtZQl
	bFCa0D9PxtjzyED9ZP10UAskOX5816JarbseJPwzVcHddxw6cXl2vi+BLUjXu2VGAIuoIUttnIE
	aEHg/clHjvTwgh1/LDWXMSUS2WpwGTeoeStT/y6M77vkM3fixSwEBf95N6VQ3vJqp/K0EdkGoz5
	uqi+07z1i3W2mESYXpyQl35H8ejI
X-Received: by 2002:a05:6830:4388:b0:863:959c:79a0 with SMTP id 46e09a7af769-86683ee3590mr6352533a34.3.1798061800473;
        Wed, 23 Dec 2026 13:36:40 -0800 (PST)
Received: from [172.17.0.2] ([20.84.158.52])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm10834300a34.24.2026.12.23.13.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:36:39 -0800 (PST)
Message-ID: <6b2c3ee7.fad99d68.1cd64b.5f73@mx.google.com>
Date: Wed, 23 Dec 2026 13:36:39 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8962900411931477135=="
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
Subject: RE: [BlueZ] policy: Keep AVRCP until the last A2DP disconnect
In-Reply-To: <179674800936.182670.2319384010175244351@txemaleon.com>
References: <179674800936.182670.2319384010175244351@txemaleon.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8962900411931477135==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] policy: Keep AVRCP until the last A2DP disconnect
   Pull Request: https://github.com/bluez/bluez/pull/3005
   Created:      2026-12-08 20:40:51+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============8962900411931477135==--
