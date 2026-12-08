Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721017;
	b=dST23vmXd/7v5VAF88ibeP6GO/Gqti0jrg4nPT3phf3Nd0lH3sCM33ZPyo1DCM1BRVTi
	 3hJB9ETvads7wCW1BDBmPOwELhObnljGbF64qXnYqgsYXeKwpP+x8cMbOfJB9eCBBBY4a
	 r3V76zndaLejBbcNLum/c7YLh2IzlQALjEAKNJeKnn2cwOfy3dvUTc1ixAKIMhj9WOE1/
	 pfxffZlUbogDk04KLQylYYQ7r5Rt5Mkqb4xheJy5gm1AgFOocn3fxSHfbL3GuuJyn+Whl
	 bPCKAVmeSaaj5pgopydLdvi8Ah4qlVyKXUDIjjbYZTVg2rFKAXkkjSHTrFgTjc4IkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LkRmdl6nLj25mWKEFe59fyWJFVU2qTqzUCgnyxwe+yA=;
	b=2NOIt/v2qCrDYIqwLzujaDiZtkNc3OlnYCSKd2dMV+0gXJ91mwGRSr9mOPcsYHPw0EL7
	 3jOIPYzinO1oBmBHYJaBGI54x/1OgK8u+X6qVLpeYT6b6m4XsH3Jh3gM7oJpbQWhN5Qk6
	 vc7cwQ9A/d9xtyoLrBAeyw6WW8SpTD1rNFszwUcz0/bBNL30M6T7jdl2FB8sg0wXaKtcE
	 T+DSi5Ihx+5eApGDFlV745jVuH29cdjv2SNphYQbce1ks9WIefzK9pHULhzIIUOKOwpSO
	 82ieWDny2SY2FDOoeUXAZoauOH+2QgDfbSkmZBhQvVFvZXrfTBR5UVDLfppAievM6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8qI0ooK;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB1E606A32D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 09:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB1E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8qI0ooK
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365d725440so36648741cf.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 01:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721016; x=1797325816; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LkRmdl6nLj25mWKEFe59fyWJFVU2qTqzUCgnyxwe+yA=;
        b=k8qI0ooK8xftbcN41Eg+U4pT6B4YSRUqBv6hSqJvUVxsjpfsRSKa6q6HnOksoXkeRG
         QaznQ7pvVzmZK7eIr1iagtDXzkAUyKxf95etRwkUleAH/QmfQRarhleJV/pyfImgdeIY
         IbshX1w0hBmKntZiBiVM2N6K1Pwv5Gslp/rm3AIzl+pVArNydDxswh1sYp51jxjHSixp
         QnzRVXLc3vrD/Y8C+2YtvJtihxLSpIISsFcpl2b7h0OgZo2yBLElxoaBXbFB9FPVrR7C
         WI88abJlvcPPIvNuGd4nsyf/u9XFOEfIZqCxyWOMFgisk/6BE4jcKQl4kGhGOjWKL0+Y
         H5ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721016; x=1797325816;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LkRmdl6nLj25mWKEFe59fyWJFVU2qTqzUCgnyxwe+yA=;
        b=AOrQr1Gnl0zfIc22/vR2gxgiA5xsA5V34fSMIX5QYIGkiuFaeq7USrFgDLYNF+nsKH
         Qpif72O6TVFB619y6HXDGSnHuM6Iv8JrIA7MaQJz9OqEXlkJrOFKtLrlafbRVx3MGOOB
         66vCbTf6lDcYWuqQme8W+bMC+OP3Njnk94suZTspy7pYuDZzJd9pV5jgNLeG0zwMCceu
         Cm9e/nOUvQKsR69A30msD1rmIh7sMis4iuRdFrwApah32vaVspZ3iomzxL9U0EU2IAqN
         3NESm8mrqkRiL06/K1NjdeiBO8atB+xgxklFjW36dFz02SsrEAOs5fS2yJLYc/D5lyjx
         EkAA==
X-Gm-Message-State: APuU4Z+7EBE8DmAZqKsBpB8vh2Xbpy9JhwH/t3Jj7ZINNoTCz9SqKhf5
	RFqkSHPcFBLGPch+jaJ+1bLwqm6fYMKuPApQl1e2zs+JKx/qFWLh3QV5Zz0HYQ==
X-Gm-Gg: AZFdTZfNxJgg420BVqFTaLBJoOi4VvzKdbovcvgh/DoUt8ngR5yeO4WkQTq/wcf6He9
	dANBi5JMajmxwhTu0dETUoXjIge1awHT2MJa1uxnX2+1zHCH8ALS5R0L+OVd3mSd6X695r78Jo/
	1X17iu0JGV1cEryYNsZxTfLpt4s5G1i2vAA3NixV4rziLqxkIhHz1/9NrnoVbMlZWc37SKBJpSr
	0yzmZfl+fLQLBMMWv4XjoXc1b9bdEm/y9grkuKrhGu+gwWGwzkQLGbbNqdXw85v3/s800Lpi1hH
	e62E9vhKEJsGMcD6rOp+071reQflqdhX1uQkTG2L193Ci1nGICa2Uk2Zv0bmugb59hspz6HzHk4
	TdQtgVePnBmyk8LMeea9CV5UTiCU/JKM/VYFaTS/UrxjPslI/m2R5Yr02RiCWRPB3kwpfI0UJbo
	2kKzKsUoMmEGSZi8q560iX9/96rWIlGSN2AQuzOWANWgTtn1PMNj1qtL/pj0ECJsSvrmrlIWo2n
	Bg5nT/ymU0RWUH5oGYZG7cTZ4/Bq2KBvyZLhyK5dhdQmgw1IsvMwoCkeQkLD3E=
X-Received: by 2002:a05:622a:349:b0:55d:3669:e04e with SMTP id d75a77b69052e-55e38957aa8mr182262601cf.22.1796721015763;
        Tue, 08 Dec 2026 01:10:15 -0800 (PST)
Received: from [172.17.0.2] ([172.200.175.7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366aaa8csm111129361cf.28.2026.12.08.01.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:10:14 -0800 (PST)
Message-ID: <6b17c976.d49f74f3.1be15e.63a8@mx.google.com>
Date: Tue, 08 Dec 2026 01:10:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4306315570563518651=="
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
To: linux-bluetooth@vger.kernel.org, _@tawheed.cc
Subject: RE: [BlueZ] gatt-database: Restore app CCCs on reconnect
In-Reply-To: <672c588b-b106-4b9f-894f-a245240da660@tawheed.cc>
References: <672c588b-b106-4b9f-894f-a245240da660@tawheed.cc>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4306315570563518651==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235125/

---Test result---

Test Summary:
CheckPatch                    PASS      0.52 seconds
GitLint                       PASS      0.32 seconds
BuildEll                      PASS      16.99 seconds
BluezMake                     PASS      241.20 seconds
CheckSmatch                   PASS      248.99 seconds
bluezmakeextell               PASS      80.26 seconds
TestFunctional                PASS      1046.42 seconds
IncrementalBuild              PASS      243.09 seconds
ScanBuild                     PASS      909.76 seconds



https://github.com/bluez/bluez/pull/2992

---
Regards,
Linux Bluetooth


--===============4306315570563518651==--
