Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231220;
	b=bCCG2Q4zx5grHKG/pfmiRUMoNAwflYOfdlc3oj5nWEVWR0gwqkiWm/XqnXjNEcnUxZQ+
	 PbdoSaZwhnlPn+o8ynE164D/0PZfJTQvIRZo3+f7qi27KPrBKJ4NujbqG+pPr5dvRnm48
	 Bw2NclSzAzksptGD3PaqBgfw8C2Z4OJx1jW6VAwIs1LCnnu+AzC2yQTjGf6BlUEzXnDL0
	 ZZWliy3tSQ2UeMG52bz+XhDHa4xDzYvBZNpfzhckD9jbWzYzUU+b37d6Wx2BncfPTHCV7
	 5AnnFgG55yEw5cv4Vxc2undqfr7Wi62RB6iltB6M6cItHpDEu20UAvKwrHHTZQs87Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:Reply-To;
	bh=/x94ypfWqyQUl3tRC4SwZ8LBILQOsnDNLcHMO2+ItVg=;
	b=VpOFByv3sghDgO+eHEu6x/m7ZUjdSGZP+g3g5Ii6F8BKG6jWb7CnrvC5+erLre0jgrir
	 52GdUutiu6xV2r8xSvO0uOZjNU4i9v5WE9akLKv29t/L/AeN+lrvyX0uCkibKGoGTSawi
	 AAphTSUiShvhNOoLoKb76Hl1NnGcyiUWOlvKTiLK+bggoz9tMIKT1o65Hi+2qnvpil+8A
	 4r8nS4Im2/zzQyJaslURB+h1D7yxAMbphQi+KrfxlLyb6k0mWELsY3p86bIMRLNEhTykB
	 0tRGiHjy73eMdXYHAJd4NMGOhztbwCsQezDZja6lno7HXzW4MrGkMH9jrdAiDY8wiWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieQorssn;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF2C606A68B
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 17:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF2C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ieQorssn
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ae5389c00so8451158eaf.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 09:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796231217; x=1796836017; darn=vger.kernel.org;
        h=reply-to:subject:to:from:mime-version:content-type:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/x94ypfWqyQUl3tRC4SwZ8LBILQOsnDNLcHMO2+ItVg=;
        b=ieQorssnMIuh+jlXNgEBhmJ9S/eLcnNskndEVuFWeZHGsAceY1G/kNTw+y2CLsXcQP
         QnRi6iQYMsX9aWD1FS3tmB4lxoSbv63GV491N2b7ko35TXeojuzDLNjGeq3BXCBZjOES
         6j7N0RNvQcDAy+8ruNsoMT3T6cS8fYpu1NLFMwD6H8HsFr6if+ecg12ZnAd7NUWFUvhH
         l7Pp/OFeX5PxjhtEttOmWYl6qKzukeYtvDXLy3TxXt/RQqnlaDD7B6byjlA3t4Uyy8Fw
         MouegdqVm/RWdezlRqZqi1WqPw5q80RbXe+baccqBmE7J5hWcypkI1IMdAzA53LgLOKl
         eF1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231217; x=1796836017;
        h=reply-to:subject:to:from:mime-version:content-type:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/x94ypfWqyQUl3tRC4SwZ8LBILQOsnDNLcHMO2+ItVg=;
        b=Uj2bh4eBerNFPAa+qnK61CuXlZJ2SiyuTHksAySBw3fIef4dNppEULSmbbt1JLUrw6
         gm011+nWEORT0wPsgDpWzY2nzOUtjl9wlNAznuz98yxWsbg/BCjTUymzOLZndu7/imu8
         vGacRKUWEGQCI1ODRbfbKU2bi5Tvz5FcHjdZmO7P5I77k6/OkBtI/iqhd9kdfIYMhZ6v
         bnAGrTp4G+SF4x4SH2bCYoLHeQ1FD6Ri35qQ05RrR3UL5VcjKXvqRnPMc2PjnIkTFHzF
         twz31CT/0dw+ve8wiaLW6BXzQ8Wd7gcwRgUe5vbeWrZXIMtvD01o7gACjPT/q00NnRdz
         1+aw==
X-Gm-Message-State: APuU4Z8xrHLDgH0KWqThN+msRNPvg6jdgLjmORZ7TR+BCFHzfRZTNUEq
	ELz/5OPbiuwJpnEehLyp+Wvnf5g6CquTCPoVd26sWYbo7zEvI7ThGwQgXPVUtQ==
X-Gm-Gg: AZFdTZc6N91Mq4NxSJaWAZc4W7fj5nPoKR6GkC9ygOb3M862FxUnyfp0bZz/HJwvW7/
	kfcy5v0dfrnp8eXJhkF7LVQItSZEge6gizs86sbBV10vknxt6neISj3LEiMcyy6fqIPnF+6Bu0e
	mXmxmCqKVbfjZvZGPoIvUnLGfUgDbtnJ3wg+hA7eSE/XyRMcNmOj+rj3B9I0CPJfuBwH+2iK4o2
	DBhy0ZzVal8l2mLdhiWkD1tBXeKRDoaQ7H5V1HlhpOr3kZJzaKyEU1ZVxhpGcZDQLkpcx+frTg4
	T261413VJ6pOIwJFTcES/4v4CC0mx3SzPc+KP6GSE6VzzcGEuHXKuI7Dgke5fqV7zTH1bhvGw3e
	GopgfA+xyWeuAPfEc5OYtSuZ69wvYERyt8glCnVI/E6KQcDqxV77uuYcmWnnRI7YjZgY6UA1OqU
	rmK+Jxly/jtNOZftGYEwrgR1KK+xhjRE9W3aZnnMRPWbRYHXSgVFl/PL4N7QatpYi9nETCRd6+7
	QW573fT/XfO2wtxYWlzQ3ZL6palb5T/Ek987ERIxJZSr7aRgyB81sZm9MlFaW69I1S/tkXr
X-Received: by 2002:a05:6820:1c86:b0:71b:790a:9ee7 with SMTP id 006d021491bc7-71b790aa590mr25446473eaf.67.1796231216690;
        Wed, 02 Dec 2026 09:06:56 -0800 (PST)
Received: from [172.17.0.2] ([135.232.224.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b6b680b66sm21847074eaf.9.2026.12.02.09.06.55
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:06:56 -0800 (PST)
Message-ID: <6b105030.b25cc878.3be93b.c900@mx.google.com>
Date: Wed, 02 Dec 2026 09:06:56 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5303701854933843276=="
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
To: linux-bluetooth@vger.kernel.org
Subject: [BlueZ] Pull Request #2841 was closed: audio/avrcp: accept VOLUME_CHANGED register before A2DP volume exists
Reply-To: linux-bluetooth@vger.kernel.org

--===============5303701854933843276==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

The following pull request was open for more than 2 weeks in the BlueZ
Github repository and it was closed automatically without taking any action.

   Pull Request: #2841
   Title:        audio/avrcp: accept VOLUME_CHANGED register before A2DP volume exists
   Submitter:    Hank-Tymphany
   Created:      2026-11-17 14:53:07+00:00
   URL:          https://github.com/bluez/bluez/pull/2841

Note that the BlueZ repo in Github is only for CI and testing purposes and
it doesn't accept any pull request. The patches should be sent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) for review.

If the change should still be considered, it must be resent as a patch to
the Linux Bluetooth mailing list (linux-bluetooth@vger.kernel.org). Closing
the pull request doesn't submit anything on the submitter's behalf and no
further action is taken on it.

---
Regards,
Linux Bluetooth

--===============5303701854933843276==--
