Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792629;
	b=Eb6U8xFQ3fiX18Gr1GK/m3klrzsrrFmjZLeOGgsbp6Bi//5eXaWvDiXeOIIUz78y1Nhf
	 /I7Tob9F1ubFARdY9e0o3f3K6YUrcmvnIzBZ561iCYfE2kP+nF5Ukjvp4PnGXbUaa1Mku
	 6ERQfSTZJR0C8ol4W/LzPDZ24AezZij+XJsTvcSYhji4BCulXF9VsCxE1jwbFKjev42K2
	 VX9/a3DuweWgQcvNFz4IobgX4/VN9X0Une8/Np/bGNpMWuQYO/+COzI+FZXT2HDGiUAt5
	 yKnyGedkOFgBBaWyDKtrgmTgkPwan906XRXwmDC264IFbM0tAWyHVzHlluJApWXY0rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LL0ipPoKiNTXuavi5he3pORFzfCszXWDEESeFU3pJDs=;
	b=aYg9cDehVuqD34XOyWCznU8NmVWZHJGruxWg3aIa7c5G4WI0M0AdDUdYhRknvvUImgRl
	 0ih7aOCBZC2yPg3nfIzirn4/mKXKd+6GQ3G0Yp9tlvnbN7gCYHdI8+O2LG7lZ+9DdBLL8
	 YUXNQAXf9jVDrlU6fggF8/4k4BYS9/ENETx9GZpmWgDK+6ewmW+/wk4WaW8wkZvvHCuzy
	 jDCEzEjolBBmQ6HdumE2n7Vv6D4Ubi5+sfTy0zoYVat2WmYMvWzMmz+IOYaifAjm+nKU5
	 YLkjozVIizKnNaYZVPzx+cFGIo1vFmeLr9UHQlxTw4eJxSdsrn2T6i/zu+cP0U1eqKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj1zvs5Q;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29EC606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 05:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29EC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj1zvs5Q
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-945e6d9ceeaso60892585a.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 21:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792627; x=1797397427; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LL0ipPoKiNTXuavi5he3pORFzfCszXWDEESeFU3pJDs=;
        b=yj1zvs5QAzVBoo5LcWt4UAXjc6x0XQ7SUa7X6KEEgpJdcv8IfyHxp3KVSk9n8fTjgn
         AAiexAiDLwM3wxKS6S1GICoO3F/9iBIyaQaeiFNIkhjvmaihG5YXQ88pi9b8heXwitS1
         ozw0XrR9ki52XIC2dwPTQRaOuXL+fnNeAkzw2GG2W06nJ/kN5lVUIDcNrq0dJtDcgTQ8
         GF1WwpucwlCam/azAgerNWD8MGhK1Uh/AuCZOoOTsTz9kHjNth+HPVAWmopJNxJUYE+t
         XybfSEit7WYO9n6WOcSQYGSpRSAe1HvjWto3PtFA2yqd3/AdZHDql2DrKugIBAzPGcqC
         KHuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792627; x=1797397427;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LL0ipPoKiNTXuavi5he3pORFzfCszXWDEESeFU3pJDs=;
        b=DoJWtdmf9XJtA+yH2LO7RfXEm4Ypsa4rD4Bndn0S1/zBw3Ajv/AdU85ud5hw9Jf4pd
         LVDWdpVE8H7/4zop7BPyxKwJJVDLxfdoQ8jMw3u8XiDx2+crKg99yPUwEvpkVVMpuB3T
         7ciGxJ5x6izaPJMAd89hlEbZPdGwvcFH7tVKUj0+E6obAEHsI8DXDZ2sh6K3FmeCmARS
         PMpg4wPcARfhuXbGpQEHYOp3AKcnoNIBTQ6lG310vVOa69KDOgRvm8JJL+pF+fWY1zia
         lUHO0V6ucnKxZQvrO2U+8o0ovA6xD0pDgjtN7itVUn763LJtbxxl0X/ULX6hRqpoyqDP
         Sntg==
X-Gm-Message-State: APuU4Z/vuJmBvT9WZG8BuSHIYePagaf5Bdyr6h+gD2TsmOgnRGBxwXAu
	NT9d7vG3gXVVj3w56uokc7EB2GSUyphLEvGfzdSa55ezyNb0rwtYCyPZdR+N3g==
X-Gm-Gg: AZFdTZee4NTOJs83Xfx57JFRWJfG2NrQBZ173UCkS5uLaPEcKTqIZ/PFiURplARFj1z
	bwUp657wY9m3gZtuOVVolDoUue3kwiywTetZZAgQYn4NnUor7HKYvJ+keRFcivIT2iAVzbZK2+l
	9nzQHYGwT+2zkCFzBgF3Yz5XNg5cnqzRLh+qa/58JQ8xB2eVGFWxF8VusJLSr383sGwPnJAvbyZ
	HJAjUiLad3vtanwEOexCiZih1b8STObaSRyU48Vm4i9oe6EcAty3AZgi/EyfRrID5tYfzW58hO8
	3EnHvTbjzzGbjsVudMulrEWKyAPWCzwJSsYZcTROe6vJ1tvrfcfk5JTgADOwPNiqygSiu9Wr30B
	dHMM+1LnWYim8xnpCL/Rfyjo3uKI8zcvoX1CgryGd1YC/Ki4BrN2B6AagEgdYtRQDEUh/nDlijZ
	7++RQHAPZh6Ns+bnIAVaNmMxwpajWhsO82POW/zcm1qPMVxra0NJjCiTmPdD8wd4uk7Mzrguh1R
	/b6J5BId6lHEtBS/MX702kccsCxD3Pqgc5rLJNNLlfo73fwJnu40rcC4397hg==
X-Received: by 2002:a05:620a:4544:b0:94a:1e1a:69f4 with SMTP id af79cd13be357-94ac2cfda50mr284902985a.0.1796792627566;
        Tue, 08 Dec 2026 21:03:47 -0800 (PST)
Received: from [172.17.0.2] ([13.92.34.148])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac432b2e6sm94297985a.4.2026.12.08.21.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:03:47 -0800 (PST)
Message-ID: <6b18e133.f31c180c.32dc89.8318@mx.google.com>
Date: Tue, 08 Dec 2026 21:03:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0671214058005774693=="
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
Subject: RE: AVRCP browsing fixes, and browsing and cover art in the target role
In-Reply-To: <20261123165932.470612-2-simon.mikuda@streamunlimited.com>
References: <20261123165932.470612-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0671214058005774693==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       AVRCP browsing fixes, and browsing and cover art in the target role
   Pull Request: https://github.com/bluez/bluez/pull/2887
   Created:      2026-11-24 00:56:39+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============0671214058005774693==--
