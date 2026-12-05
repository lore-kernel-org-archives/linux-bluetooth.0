Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453320;
	b=WPJyJwU5nGofxIrlP2LKLnCSQZV4hIXm6EmYyrmzNVFkm9hogHcp/yLg5lr8FCSq+Pm9
	 QpUisA+aYsP5g4CSfP9sARS2s8gawPOjj/lalU7dy132tXcAlpXdWZt/6carOjn1DFHMl
	 SLk2R/c3rWyn/7Me1flyOoBnoAWhT4dIsZG93UBxI+y/+4VIDFJX1Gc/O1QVqA6YRJHS6
	 MCFF9ispbMkCYd4qSNcZ07UhJIN7dbgrBhSsRSWsQUl7pIVJat5z8BihJZMVo3rYq6Q0e
	 a4CHFyf9NNx4IpqH0FipxWsxvwthnwOOH/XfsDiKhSoRSLXyZOYUzmp4MpDYTULQRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ltfi9O92fAI/zZOdJu9ZcKgs/OWE9v5ZVnq58MUs6YA=;
	b=zjawpulbrfmso2QdgNw2PkodedaniPGWKx8toaNLxbPN+2OOoEHxi3Y8UKt1rDh6UGkH
	 uyg+6P81SSfO/kUAWS112larB2tCnbBqXwd0ucv4B2PhQkWeEJ7MGOn/0dxB/KppA75nQ
	 zwMlh1fu64W1Lsz4ljcNyu6w92twFNN3MBFiUYfRt5aD1dTgGrZ28CDQOhVXpgUESnNSD
	 pBoYAwavogvBtg+6+XJGk22DW9/RMkJHjc7pLZi6ioXre5E4+uXFF3dnuO7oeTDSLtbwZ
	 4B31xZPpdEmM3SiHG4RK9ZHGRgSGBRrTYEztVQzv6lyD+8vJt74LVBeYVGuWmzHrDLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S15qIn6;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DC1606A332
	for <linux-bluetooth@vger.kernel.org>; Sat,  5 Dec 2026 06:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DC1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0S15qIn6
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ac9be615eso29434eaf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 22:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453319; x=1797058119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ltfi9O92fAI/zZOdJu9ZcKgs/OWE9v5ZVnq58MUs6YA=;
        b=0S15qIn69qZWTmb5KRrpPu2xiDSZNZoyAGnvH7ut9JwyxkRWaLtryzDeXJnQxK3Blh
         4Y4IqmiQap5KNJPNoeg05qBQ4uye/U5D5CsyD3UH3Cz6QxAkBiwLU63kqbxbyB9FBo1D
         WvTrdiaw4tUNreqcHZQR1Iq+k/CI9CHzXeoySpOS6WMsuvWXZh3Fi1sIB/1PyT4bkgJH
         qex31g+RXBnXw8wewCQb81iRIazEYaSaJXPkZjnsNCC2Z+lohVtk4MSoJntvDA5x4GRI
         k7wkT8Se0nwkrs9i3lYNAAs1Nk5B1s0xEJ2T80e8E0APNbSjvvYitGMF7kgrUUCJf+tn
         PuIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453319; x=1797058119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ltfi9O92fAI/zZOdJu9ZcKgs/OWE9v5ZVnq58MUs6YA=;
        b=pO1QAiRzXo+DdpNd6vRNSXG+lf+yfkKB5mYIel/AlhGzo1fWSElDOcVNpYD2qhhFWQ
         W0GShxANLourofE7wLAws8lsGQD6qNaXfAG13UKL/ILH+KBh6IrHY7hVemPbCKE44WVZ
         CADJ2K6LPjUjB0SGh7JX9ErzEp2GNNPgw87KAmOrbxLr+R0nwmTeJcmZ3nSiKyYqEbxR
         /R5o0wLKY7iL2C9cv86z38xCUXPbMvKd0kiT6qx+TWtsuF4fIhJkKXG4Xzm7RBWOxwRM
         4MlbIC60d0ykunpzHUUz4dYpeQjJtpfVQqDhcYjcixD9S8JKXQ4opuevPV5ga3Cxj/j1
         3cfQ==
X-Gm-Message-State: APuU4Z803okE4kldqYBasgt4nGsLzNUHH7OcCM81q9kOCWzs9s3vpfBV
	iirxStUocovjpkgkdBBmpxrnA24R5y1HObe4K/qCzbQyZ0MB8cJex1qepNZuRGvtZV8=
X-Gm-Gg: AZFdTZcRc0TbbXhhZNjR//kLJRCKAMmiaUVgYpt3hOZLHA6AcvT3IhPqYlOkAiKOj4A
	zBnft6317O87dVFU4MqgEi+pPdUefc8mX7sSWVJ69EhljUF3Tw/uID6PmaBhWWh/gPrP5A5Y4zD
	mecrHJCOIWYaZ8QaltBG6d4lrGwUUV4XscqyGskX5Bw1B0aGXyBYOFdDbl80R0hLP2SzZtD4TwP
	wwpWb3GvRiS5Q/5QXrhkQskZaxaymEdwA6vQmDoWOjpNRA69iDEQ02T2Dm7cHAclRus1iTF8dMx
	MyEoVX0zxogrrM2Nd1pjmhfrn7WXCCyN2bFFXV7Q4ifAuPYNmlYzMOlep1RMf6rUYJTmVlB3Kr3
	dZsDAqZI6rMWecRfZNYu++zKKHje93GWUbD0bU3CG1GEQGny25x/viDMSeUwa1Fjvs8l3id5tBb
	9ldfrBnob2rmX1v1rayj1MRw7+zQCVcbXa9yRy4VmdlQsblJbDnnVTcZyO6xqlbBGuCZiK5t8DQ
	ujfH7dr5vEdGSXs0xsxjM0Q4qAHEXc34T0/O0OYJyMn1oWV6l95O/qPOM43bQaQYQXtqkELAlF0
	cx3q4KXspY3loMs5DIvg+CJyeLibNNjxzri4OVGWz7gYnR+5cYiedWoVAX1KmeBu3F1JXt+7nOR
	FuEVezM1f9qRBOxsQwXrNxNd01FOp5g==
X-Received: by 2002:a05:6820:e10e:b0:70c:bf79:3e6e with SMTP id 006d021491bc7-71bfac63fefmr2131045eaf.0.1796453318900;
        Fri, 04 Dec 2026 22:48:38 -0800 (PST)
Received: from localhost.localdomain ([149.40.58.26])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beee02c30sm4721082eaf.0.2026.12.04.22.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:48:37 -0800 (PST)
From: Iaroslav Voitovych <yaroslav.voytovych@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Cen Zhang <zzzccc427@gmail.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	Hitalo Souza <enghitalo@gmail.com>,
	Pauli Virtanen <pav@iki.fi>
Subject: Re: [PATCH 0/3] Bluetooth: hci_conn: fix SCO connection reuse
Date: Sat,  5 Dec 2026 07:43:59 +0100
Message-ID: <20261205064359.604262-1-yaroslav.voytovych@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261027165009.2401154-1-yaroslav.voytovych@gmail.com>
References: <20261027165009.2401154-1-yaroslav.voytovych@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Please do not apply any of the three patches in this series. I will
send a v2.

While reworking the series into v2, I found that the wait added by
patch 3/3 can deadlock when the controller is removed at the same
time. f99caa0d2467 ("Bluetooth: hci_sync: invoke destroy callbacks
outside lock") breaks that lock cycle and is in bluetooth-next and in
mainline (merged after v7.4-rc5), but 7.3.y and 6.18.y, as of 7.3.7
and 6.18.66, still lack it. I plan to fold 2/3 and 3/3 into one patch
that does not wait.

The details, for anyone interested: I was wrong to say in 3/3 that
the wait is safe under hdev->lock. The call
cancel_delayed_work_sync(&sco->disc_work) can wait for a running
hci_conn_timeout() while sco_connect() holds hdev->lock. The worker's
hci_abort_conn() can block on cmd_sync_work_lock. On kernels without
f99caa0d2467, hci_cmd_sync_clear() holds that mutex during controller
removal while invoking destroy callbacks such as
add_ext_adv_params_complete(), which takes hdev->lock.

With debug-only delays that widen the window, all three v1 runs on
bluetooth-next da3cc02587c6, which predates f99caa0d2467, reached the
100-second limit without completing; all three base runs with the
same delays completed. I have not seen the hang without those delays.
