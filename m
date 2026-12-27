Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798395162;
	b=ZwvFXvb+HJDQUxZDiK/Vizrw6L38oAz9ua/Ri1MzZLTFH2hUX6gAOwZMWPvZfFVFx27d
	 UGJbcVJmkRjo8IwrudOTIhCySH/1YfgTeLBvLQ2+dEQ1UPTRYQqT5fLB49jubBTtlPrA5
	 1VNXoU09+3bUXB0zHPLgmzH3kqEjVK4VuhICXm615v0r6lu2/j0P/EriYt0+Pe8dUb95y
	 7fDHHPk8iTrCzqwU3IRr5Q4DfXCOdmLYkdzBQGINV+w0ebbYhzEgjmjOqmyFP4IfBFOI1
	 4zarC1kky53pW0Uy+/YtBzlrMbMSeJixQPEHa93yYgk0yinf71jTxNF5z8JG6RnSZdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=X3LB4mzEwNrJiiPLGlt8z7Hrb1gavKiUCHqDkS+xYq4=;
	b=cTgeR1jDBBC4mvSdjcpKc4Jp6/ndcA3JhtjDlz63xgwwiYupw5bzmgfzQcK1F3qZJZHd
	 ug19LscK8qdKOILb9SDuw73owHCV92RAs+bOEaoTmdWqG/19jwN15YocmTHc2fwnvk016
	 hJPX1dP9S0mRaYMhErCqPynxJoV6hzo9OBLV7hlUpmffUfhoO3H+REXHpcbKbmD2dCNxH
	 AVIbpMP3TfphGroBNpASWG7LVa4NDKp95/7QK3b61rcTiP+QiS8XnQcP+VhVxQAjqAcMY
	 7U9j/SbYl88D/kQU7UWCH3RQ5Em8pMqWaoGc4EFhiHSePRzoqNKSaAu18AuoRnjl9wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0CxfIc4;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47995606A31F
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 18:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47995606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0CxfIc4
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f712c0186cso27423975ad.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 10:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395161; x=1798999961; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X3LB4mzEwNrJiiPLGlt8z7Hrb1gavKiUCHqDkS+xYq4=;
        b=c0CxfIc4PNPHWCp+4U9Gwc3D75ZahAOIN3YWofZcF9XZawNpioF0S4dMNrs3GqFZia
         7eQaYEX5qPelmN8ALuVAg95aqOMF9DLqJZwSroTb9mHY0SjbWqxx9i9GQGnDMlWQYzm3
         KA8CL/WCBUDsBaEHDRvKJbilHfBfAv2V3hKo4Ue5W9pwMmZzdyphfTuNhDsjSqyAawHf
         7u5kiewCyr62w79QMCdG7d3bXuVtO1iPl37T7unHf9Bc0UOIAM5xXURwY/qcXm9hviMz
         VU4BkDt3b4oGaFxkjBQMwNUJT1duNrO0XTXwaS97Qx6Z9RAtlERQ2VokkVFmei9fP5xe
         KmfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395161; x=1798999961;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X3LB4mzEwNrJiiPLGlt8z7Hrb1gavKiUCHqDkS+xYq4=;
        b=pwBidW1JMst37dYnOX/vBTlml3iDSaEzc9p1lgip9n4e2702vkn2CWw6bnyZ38/Xum
         6kdx/Bjg525F3rjajKdjAmVRrFaVgdsdt3oDb94pBSUiqX9Kx0BdvJJ2veq/xdTkErsv
         uk4s0AIqKMWBeiWlxO9E5pF8Byqhi/XbjACCGpiaPEOwWQMvEANCNc+xsJyr+bxSCHBY
         GB5GKjOgTNBkNBMd50oI/8cJKGf0GxO23ybBwnwwoU/P9HePzzu2FY0/Qc/p1puIiwUj
         IT0d1PRHWWneb67FaJkevx1DyhnMKx9SYeiIpREafO1eGLvX2IUbXu4dS84spNRdJB44
         N+5Q==
X-Gm-Message-State: AB4q+uHZTfjIK811CN9ALX0Jis6RBgjG8232rRkBcn9QRO8zxVH5Udfm
	zmLvP9k1feiFkZpzlCT2/drB3IQuFTV235vItgkK5mBnC42WthvDqyc9340MuA==
X-Gm-Gg: AZFdTZcJ34clK35Av4lGvDho6qeaQfXGkLFUsX6efKyppqdYUNIE+R0txF8LxgOwzgj
	0g1+sKlzx8ZK4zAZawzBJb8kYJWSP3C6nyIM/SAquxuN2mH8TnnMOVJcakGu80gTaMBYwbMOWFN
	pXmcZfr1MsFgmeCYyzXtHYK0wAvadJDYOd88ghzsSJgMZlCQSbyLt8iYCU1o4OZyZh4xEkM58bU
	i4vEcLtWmK2Xs/PVbunz+Vg9Z4WdgIphLebPQmJALJHKAR2L0Ti1Gi1LVRW7YUIgbOXG+nJssy4
	ntesAabt8+y2Gcecbk93ydOptw12Knt/E+Sxg3Ua8EQ5sRx4tqmM82Ot+upTQojnOE+IvNqV5bS
	Syyiv49F77G5ujWsIOmfkK0Y7FCx46ObZZHtTAQtmmmU+uCelkBFxLg8JwiOe+X/iqxjQyoTLSf
	kHpGqP+FszWSJ3bZ9rRqto0QL7d1IzrTgk30QJm4yZ8iSF0hcysSpGObvo98vDTrXetv2QgPVZD
	6ZQdZtP792G9nuF04MMW5XECC1taI4pw6o7imyhfpKMTiaFuAFgsCzCivlTnXw3ogE2pRLXzgEp
	pCQNDhl35A==
X-Received: by 2002:a17:90b:4c8a:b0:3bb:c362:fad0 with SMTP id 98e67ed59e1d1-3bbc362fd08mr12984096a91.10.1798395161479;
        Sun, 27 Dec 2026 10:12:41 -0800 (PST)
Received: from [172.17.0.2] ([20.120.231.216])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm20983190a91.3.2026.12.27.10.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:12:41 -0800 (PST)
Message-ID: <6b315519.a9b4088c.d769a.ca0d@mx.google.com>
Date: Sun, 27 Dec 2026 10:12:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8492188517159778468=="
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
To: linux-bluetooth@vger.kernel.org, congnt264@gmail.com
Subject: RE: Bluetooth: virtio_bt: validate response length in virtbt_setup_realtek()
In-Reply-To: <20261227135757.644886-1-congnt264@gmail.com>
References: <20261227135757.644886-1-congnt264@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8492188517159778468==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254733/

---Test result---

Test Summary:
CheckPatch                    PASS      0.50 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      0.20 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      24.66 seconds
CheckAllWarning               PASS      28.65 seconds
CheckSparse                   WARNING   31.16 seconds
BuildKernel32                 PASS      25.86 seconds
CheckKernelLLVM               PASS      25.96 seconds
TestRunnerSetup               PASS      596.41 seconds
IncrementalBuild              PASS      25.73 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
drivers/bluetooth/virtio_bt.c:345:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:345:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:345:25:    bad type *drivers/bluetooth/virtio_bt.c:345:25:    unsigned short *drivers/bluetooth/virtio_bt.c:345:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'drivers/bluetooth/virtio_bt.c:348:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:348:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:348:25:    bad type *drivers/bluetooth/virtio_bt.c:348:25:    unsigned short *drivers/bluetooth/virtio_bt.c:348:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'drivers/bluetooth/virtio_bt.c:383:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:383:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:383:25:    bad type *drivers/bluetooth/virtio_bt.c:383:25:    unsigned short *drivers/bluetooth/virtio_bt.c:383:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'drivers/bluetooth/virtio_bt.c:386:25: error: no generic selection for 'unsigned short virtio_cread_v'drivers/bluetooth/virtio_bt.c:386:25: error: incompatible types in comparison expression (different base types):drivers/bluetooth/virtio_bt.c:386:25:    bad type *drivers/bluetooth/virtio_bt.c:386:25:    unsigned short *drivers/bluetooth/virtio_bt.c:386:25: error: no generic selection for 'unsigned short [addressable] virtio_cread_v'


https://github.com/bluez/bluetooth-next/pull/1456

---
Regards,
Linux Bluetooth


--===============8492188517159778468==--
