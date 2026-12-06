Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796554516;
	b=pbi+0cPFghqc+ZsRJLrpi5K2y2WG1YZI98nmROH2ZMr6W1YnSzzZkfEw4s7OBeqo5W8+
	 DFmC+z5zmIBLXgmIC47pRl05FHUNH+2phP6iETg6wUP6ekBVBS02LWYauDJBXXfCRSbXu
	 Y8AUoithETufq5PptNWB6cTw9NeFIOZcxv/MX18i/JadhGYVwSp+1LlYrVqzg567miMb7
	 bFl70vyyjKUSxltSfaZpDopq0PKGwnjPbQVciO7OMh7ve5N+ZdrZ4qA44pT6w2dwlxIYr
	 ToyGRQ5PaPfNx3mHlzpIgiCrqIrP6n3SoV1ty2FJQiqAkrmVNbI8+HmZmXY0TwGpq0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796554516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=tVLq+ChxOmYVKfN7INm9fPLUBoT1wvQV0UdhgQW7AV0=;
	b=y+KxsQzNSoQyYVVaQN7nbkQMp0D3YJlbakY4EZM+0D9DdxDt00U8hfjBIZE9GOJUflm9
	 ymZxo0BkSWXye6OcKzaxgEJzG8/y9yw+Vysk0g1glGS/dqXZIXbKXqWMMLQ6GF3a8c60Y
	 IIaNwrTiIwtUsM5gKjfBz7fuHCRKSCwliXN6xLigX1Vo5NlQSufijv+khIfeccwhQTmqH
	 0EeHVh4W0Od91tl5kH+LMb/2h8BWrAl2Ihf6z+OEePaHiUMRbNUyyLmZyxmMCrG4GFu7Y
	 yvtkWS7MlfXo6XbYRYjUMN1z0IiuA0bYZC4M+C5oR5/epsmmfFfPuvNKJlynSeI12dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud497GrT;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B25606A31F
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 10:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ud497GrT
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5364d86f7f0so32212681cf.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 06 Dec 2026 02:55:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796554514; x=1797159314; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tVLq+ChxOmYVKfN7INm9fPLUBoT1wvQV0UdhgQW7AV0=;
        b=Ud497GrTKna7eB0P6uefObaT2yJUWf+S7bUFsjTGzhKWeEviEgk5TvqXKr0hk1Rzgg
         UnYqQ+GVvS8u64gR7vAp3mSwVXY8srM6CJoZ8IDc/v/iLPEu2xizRvu18XSjxay0e04j
         DoCpD7E7jbup0CxjltvFFiIIIVS5TM6hmHkd5ewjeYDugaC/fy25QZqYoCLEFfWS8Juy
         ddqUlD70DT07s90hmR+l92TOhLvj+eoK/eiXAiCoioGc8qGceNXIGxOQ+AFpo0HJqveX
         tyc3EFYIbWVnMXxT8M2/QR4CRlGd96RovWIhEvxWJb1QtV9P+vPkXmfipXRERwNdgerw
         2bUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796554514; x=1797159314;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVLq+ChxOmYVKfN7INm9fPLUBoT1wvQV0UdhgQW7AV0=;
        b=NqIrXT6mMsAZYMF946vD7GEOWqQaomYsHRJnIAGXNFYqRRk6y6UiRRdygQ5V04g0mu
         Hs39fXXCpMJaWmICyPAyrgSYDwopI7hvZ6Qnh44zpDpJHzaXKxUZufs6WUEAoecSrC+Y
         lGJrguMIAwg8C73kYl6EtM5TVDAJ/3Q5ne1Xb1Kx8Q3YYxmWUowTHtxQTgmz7DKpm+jU
         RPqu03cqfv13bJbC2Z8V8jtE+nDp6QJjR+uFEE6iLyc8uTXdgosSShWJGJBuqVFNMemS
         iNY4FIc3y4p2XHGFI0cVp6r2r+5yG4/goHDpsLPvSsvvljDhCpHjrsp26HXlL2xHEANq
         lH4w==
X-Gm-Message-State: APuU4Z/UDUqrXEkM+0TDpXjOR16I+7wVXXpz5d+swJ0Q2DN390K+wo1o
	xUV2f5+TJo5hR9ZkTdxRqjRTho9Jjyit+c+U4+30AZob903vKm3WLkzyKCG4+w==
X-Gm-Gg: AZFdTZdhtqZgjuM/Ea7Fk5O2BebHqAkbe+Lmdy4w6NQ3rlpf3EWLnRgSdWFAymUE/lk
	x1DNTbYFyf9BYP/M77zBSVbwr8U+xlyIZwVL3lq5QaXZzjLEDrvsOYA/+flAP1zh8pHUAvJjbP8
	k6byXE566nAPeKAnSaXm3v25CSSO7CZNpU0cv12tJWv20RgtXqaEMS4ogkr02IbSZKWEA0u1OT0
	6dGVC0Lxt3F7Df26zt0JT2g90uP+9E1QSgIjEoZBz6p2rdbb+halm+mRQEyriqmwfn3DytNSHS5
	ra8k6oj8DHouU5G7TVmHocExMjRZIQCY9w2WXKD6RFOl/BRACUIKGZlJp2MVqNAo6dmf8HJyeg3
	QCbFtV/o9Z8Q7+jZDloPNILF6oB3myasZbZj7oDzFcR4SRCrJ38EpjzqUk8e3O5rlr6eAvCCkys
	g44nanpX8C2t8MDpQuv/YrVUzr3Vj9F1casUz6aicEYiFo04gu0yYfJ369pZZTejNVfed1dlcQB
	c3yxIZzRBkURjCWIyaxhZW/zZH5Uh8+D2kDEBX5Flv+XQEwBH4H7WpJhGvJbFA=
X-Received: by 2002:a05:622a:4209:b0:55d:137a:244 with SMTP id d75a77b69052e-55e38957c64mr109250661cf.12.1796554514638;
        Sun, 06 Dec 2026 02:55:14 -0800 (PST)
Received: from [172.17.0.2] ([40.76.239.144])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3669008fsm65277961cf.26.2026.12.06.02.55.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:55:13 -0800 (PST)
Message-ID: <6b153f11.1f6d1e42.1fcb4e.0f51@mx.google.com>
Date: Sun, 06 Dec 2026 02:55:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2811751534063611345=="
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
To: linux-bluetooth@vger.kernel.org, muxianli5401@gmail.com
Subject: RE: [BlueZ,v2,1/2] device: Fix SDP records without a record handle
In-Reply-To: <20261121055157.131496-1-muxianli5401@gmail.com>
References: <20261121055157.131496-1-muxianli5401@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2811751534063611345==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v2,1/2] device: Fix SDP records without a record handle
   Pull Request: https://github.com/bluez/bluez/pull/2863
   Created:      2026-11-21 10:20:16+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============2811751534063611345==--
