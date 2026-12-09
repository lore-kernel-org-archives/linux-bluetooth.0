Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792626;
	b=j2ehsVP/Uh4bO6sbmXWcX3Y+FDBfRBH1UFzVf2eHUtbJ6GRJaOLTGReDHzA/b1KQoa2y
	 DET7xw/HI/ADLquecweZqRjU0Tk7+ZwPJsZavgJKMdOfYJW35ZCbHJuk2PU7x4cDQ0zv7
	 XXiXJvYSsmm93teDl5QekvyPMS3j5uXbHkdoJtEwsnxgNver0HPnLrqU3D5I9ma5+3AhS
	 NF7r51+Ixg7lhKzFSctPes93PBXnViGC7FObAyoBUz+cg3a+BuT8ivZZRHHRcMxAyZ+H4
	 Zj8wj6CTuPz2PaxAw1bavE7lBc8GNPCvcjUADBLQVQp8umRWcdds7uBgbTvPkMIX51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=gIkQ+hz+4fWGfv64zOyI0AcVrf/7rkSEeLRDV3tI5Wg=;
	b=0ZyLSkVpCK5jsYbnDXb1S2EsolaV5y3+M5O/1FrAus6m4xYLdm2qPAWVSB6A/9jlOC6s
	 KYgkLjd17OBdJKVaYD+9LLFwmCbjR6x4vlUwHxy/47tqAbd4VO0APoxGgRJs0EWQPBQew
	 f9sSbvkPh/G6Z5ZD6UADPx+tFfs78qgeBYZuLjWQQZvKslbYydMoo4A04VHgXKDeVv0Ks
	 Qni/84XiRkcUA2mY/+cFIbNIGWubHXK8RigZzHafUUlVv1Pk30ydDylUdiiuh9psT2F4b
	 0DOmALv/uiv+/K/HvX3zQHisncAC/ic6ZN08Yl+hidAYRJm1j9bCz5CA64YxMdP22rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BD4KFkns;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956A3606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 05:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BD4KFkns
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921cf98f9e4so3055806d6.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 21:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792625; x=1797397425; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gIkQ+hz+4fWGfv64zOyI0AcVrf/7rkSEeLRDV3tI5Wg=;
        b=BD4KFknsGvcRNaDXQZGh9ELDEhBGXvFGljoqhQ3dT6PASjmVzACkAo54sa8S830L8Y
         OR6QiiSxs5cItNgrjA2OcgaZC5TMER8Cyo8I5nODfRBdewNXMd61iRD52VRv9CoSRa5b
         ccPCajH8qDy47V7l5FcaxXxdTs8KxwQu8xdX51YtxBs/lMZp58sEMXGEBki4WRUzUkiD
         rbvohMfB1o9cQY86huWzI2TRRpJQ2+yJYwveINIRCeW3xPBcs89G6uM/FlLZxwScqOv7
         qMmc5GHggFB/Wev3sM0eH0cFJ2swQz63fIWxcuKPpXxNY46+tckc90A3e4OBUDbQhCpC
         NMQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792625; x=1797397425;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gIkQ+hz+4fWGfv64zOyI0AcVrf/7rkSEeLRDV3tI5Wg=;
        b=bbA4uhfwmoizzCuQaWbFi14QO7xaUluoPq27TpHNt8dejFeGl5vAfPqcWJu/lK6xk0
         XK0QP+ogxEANYStUtueNQ6LhDPue+c6Uj6d7j0uPk1W720YFlEloXN/eut7ihCQ2TYQf
         Jnt5hWCpZKkXYqr0EDcTU31Q0lUMCXxMG1yxJd6U3VklL/wIZc1Cl7Qk6v3kzg+H2d+C
         3we4JL5t4btU+D1TK8LQQDDKOucgGplX0rXvTfsy/Qnq4VDr0eBotiHOUieXD/urEhIZ
         hkYfxHSPiGMl8hRV2Qts9R2Zg3vDgiMGvz9s7ElDfQbp8u2hqdzZuQxHThl2axHoobMy
         Pm8A==
X-Gm-Message-State: APuU4Z8r81rXcaR9dq4eqRWKyXTbehQwo1YG9v9F8a/XK+GFQEP8IEC+
	yJVyu+QFNkBpShrC+GZn2pTHmigwyLw/CwW1NJJdkTpp7QGCpQShnOGztLZjjQ==
X-Gm-Gg: AZFdTZdjDsI1DnoDpVUZjgH7UsE4cCO/hgo5nyAAAZ38heqCDBbd80xP7so+cE1qIKZ
	NVDanI+biPjVGfRFWlTQItbEIr8L9fF8DhisZAQWoTKLkjXUN0rTs01RGbyEjUpcxaX56zSfjm6
	K1OptVNFSsJsK3lQ41iLTJEYEOqHUecJLnEVezrK9szUNzupPLqxlUPX7OIZpsxLvat3dmDgWZo
	ui7IVXZS9y1kHC7K86+yMaBcvvHyl70wgjySbNe2sVa5l/3miYp6ixQZVLvCqlQU96x8JYxHk6A
	Bb7vLB52q6u9OelyrtolKLgVH5wT6To8xLG92khaAwmGZxs95QFK/vPb32qE5UvflBf1T+9gMe1
	e1utaAD6EJjejB3Z7BNy4x0ttkNg+fFg1nN35xp0+g0zkQGY0nb7MQO9YhVN5lT48EtpX3BIIx1
	AtD282pnDuJRwfWfYjbhXGkVtexHWH8epXiz6pXcjdqCmOyuKg5qOYK04lZfy0Pi3uSUudsX/MM
	hhXgZ77vfgugeYxzTDZ5Df5yVM3h4IrNTj61ec6bRNSmx88LSYUiuuE6unhBbc=
X-Received: by 2002:a05:620a:2956:b0:93f:232f:658c with SMTP id af79cd13be357-94ac2f40035mr291755385a.71.1796792625470;
        Tue, 08 Dec 2026 21:03:45 -0800 (PST)
Received: from [172.17.0.2] ([13.92.34.148])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4426df4sm93922985a.18.2026.12.08.21.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:03:45 -0800 (PST)
Message-ID: <6b18e131.3b39db7d.257902.8061@mx.google.com>
Date: Tue, 08 Dec 2026 21:03:45 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4863503441137634854=="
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
Subject: RE: [BlueZ,v3,1/2] shared/att: Confirm indications without a registered handler
In-Reply-To: <20261123171241.511211-1-simon.mikuda@streamunlimited.com>
References: <20261123171241.511211-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4863503441137634854==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v3,1/2] shared/att: Confirm indications without a registered handler
   Pull Request: https://github.com/bluez/bluez/pull/2888
   Created:      2026-11-24 00:56:57+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4863503441137634854==--
