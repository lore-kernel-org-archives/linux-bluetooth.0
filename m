Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796603103;
	b=rDN7Fr3mbtk9LKglsxe8YaR8KZAR1Dzwc90QSF4mEJ7aBldXoCFCJttqIlWBS/QjuO8q
	 m0ZECtOy1ek8/Cq+9gtyT7e+ckJu6PLf8KPYGiBQhznIak4R8oyHFrj5aOVjmUUAwOKZW
	 idTAv/dTiwT4pwgmK0nMLdKIjH+rxNnRNJeFdYuV8H9XOl/uxZ4dK5wPAo+Ake/0qRLU3
	 MQ/1QRPrkjTHXhFRqFHgGZ+tHE9boFXExNJFaWex0Gm1UOWR7EBFS7ymOa4e+ln+udITc
	 tlHnIRAXCdMXEdYD6Wc5ZTEuTQROixnLsHJd4pI3N1beE+u4FRhkCsqPF/hJfURvqkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=85rVDlPGgpgnE2/jrDRg20mzOiUULODO6IvQ7dUJrgw=;
	b=vnR2GNvqrI0ueL+SWnYg2MFfdTXANn1OCOqUOtjBgZGWbPP56Y/zqLwzFUv9b28BPoSq
	 cSgNxL9WXikaoXzJlrWY4IoSiywr0ZVOb/DwythLOThidGSEfzk4NWKnQdeUgIMfqPTXW
	 ROZEc9R0nLYrlgZTVW073lyz7DfpGUS8vZ2JFLY4AsJtS0IvqZZEW8YHhnpxn0x7eUr1s
	 mYosoYXFS6roPFzY7qbhiDbOYALulPwTUBRwiN7agULj2ydTs0OeX1BCJvYvJkOr8wwc+
	 OacNN+Nzrv2OP3Fox4/1crAE4cLg+ko35AlfXQMKa9BjOR0ZDRyEa3wOA5EMh0Z1UYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F4g2/C/7";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E138606A321
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 00:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E138606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4g2/C/7
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1315200b3a.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 06 Dec 2026 16:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796603102; x=1797207902; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=85rVDlPGgpgnE2/jrDRg20mzOiUULODO6IvQ7dUJrgw=;
        b=F4g2/C/7kp7HBpxR2VfL21wgFh+/V5LxTJJPdAzDKvQQw3ZRu3kdY6YR5yA+6rg0jh
         1kTcJs+oXkERNFhNUZqVt218nfuro+RHYtoA2PqmTlFgEhhrq50Efzwv/iSaRLmhQGKd
         ppB7QoZAwRxT0xTCrAedJo/qg6RHmHZPKhr4asHvF18v1qhEFOjpZ02pC7ELVXlE7IEm
         rIlJEgpoSsPdpCQf1Q+QG/VtojsHkuUYBEePVlE6T2u9qTk50e/RXKuZ2ij+3buIlQaP
         iI4gdd8cUFcVnRzG7PcmTM/MsODJCWfI0R1PrRBpHbO5rWMuJgO+fbS8rYRIATQf4rjP
         VKaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796603102; x=1797207902;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=85rVDlPGgpgnE2/jrDRg20mzOiUULODO6IvQ7dUJrgw=;
        b=nbD57ga9Kx7HwdfKB/zKKDnkfKvw99yymzxrPE6y5rpMR9T4GGIr+PpQj2YplUPEEc
         trympAN1oxHS5ZPHBZJiX79qVeXaJgmlg1qAgze0XJOHafSB9Pihvti8XJdDR2Uf8RwN
         Wq3BWWyVHnLtl+n8yMfYweON8A2ANcwh4dC/lXfHwnmsyHLkILcdPNvx2Pc2i+F+H131
         VZCU0zGn1Y36TOmKsoOLOEndL43A1Z+qG13vVbRLkJqwoK8j7AzYEznSok3TR7IUGh9Q
         /2YmC2ru2wXZg1MGIZSYGFVvBDpV5eOuPu4tsMAZjlXQno1QLR+qJng4CFYrhw2A7scT
         iqng==
X-Gm-Message-State: AB4q+uEZ8anX0NYgJzxB+Fh26xQVsIUg37DQCeZXJEEVQQwSEzk5LCH/
	8iAIDuJzNyjnHO9tXyhwcrXuUH3DIj9/j45zaZoQCrov/pnwYDLf+Ba/7ddtrg==
X-Gm-Gg: AZFdTZfTolfZwQuPgKj3FHRka9sQFYLyU8+1WGVmZ8NAqv3n83nF8NfXHLDwENJJtNT
	7Rq/f+kvfhF4R5e6s+oleKCFQk3mR3gsOrQOiRdKDA2ltsxpag5isT4Z00j+2nCZmO0qxNB7v9D
	mZIjcUrnoasPqSlCaxtlVcN3PzYx5e9WzXqAmUcHf6UNrK/0EyZpnbIgh5kYdC/xjuONXCHRr/I
	yOJY7CDCh/Xt5kT/8w7M9v6CIXFWc4OOJpleR95dRvxGqdljJFfFRHiTO52KIE8oepTiRPtzBki
	rMxnBzdDJLxRH3yfV1OpvxVND0/rv+7WsTJxsA+B0QLpS1wPPbGbEf7w+5VbqhAYybwgrVElG93
	N4MdCS9bPYdg0jBWW62bqeYdL+jbKQ89OYHPRk1hiZXs6TnItTcb6cbuGluJmPIFoYGAGhjw0kF
	VMRoEzKpWxOQ1eND/+vt/5106/IkCYoThwSlvEBWMjxQHwIclGvpw67LApPuEruN4HfNq3KIISP
	jYtHoOXKHOzX2+IJhvs70USV7ZxBPINtnwHbDGYR2m/qzhd9ZOpjq5HnF+c
X-Received: by 2002:a17:90b:1e53:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b5e063e1f3mr8131506a91.53.1796603102296;
        Sun, 06 Dec 2026 16:25:02 -0800 (PST)
Received: from [172.17.0.2] ([4.154.55.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm19539085a91.10.2026.12.06.16.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:25:01 -0800 (PST)
Message-ID: <6b15fcdd.46eb37c6.163aa5.081b@mx.google.com>
Date: Sun, 06 Dec 2026 16:25:01 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5694476626034427999=="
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
To: linux-bluetooth@vger.kernel.org, artu72@gmail.com
Subject: RE: Bluetooth: L2CAP: Accept LE Flow Control Credit with identifier 0
In-Reply-To: <20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com>
References: <20261206-l2cap-le-credits-ident0-v1-1-d63fb9b98ee0@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5694476626034427999==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233608/

---Test result---

Test Summary:
CheckPatch                    PASS      0.57 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.21 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      31.06 seconds
CheckAllWarning               PASS      35.67 seconds
CheckSparse                   PASS      37.90 seconds
BuildKernel32                 PASS      31.03 seconds
CheckKernelLLVM               PASS      34.90 seconds
TestRunnerSetup               PASS      754.36 seconds
TestRunner_l2cap-tester       PASS      14.99 seconds
IncrementalBuild              PASS      29.44 seconds



https://github.com/bluez/bluetooth-next/pull/1296

---
Regards,
Linux Bluetooth


--===============5694476626034427999==--
