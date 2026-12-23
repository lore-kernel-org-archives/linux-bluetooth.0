Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017255;
	b=c1iiPL0h2OL1ZGm5uyqAKsBaIe9+ZV3NLWLlZ7oYpVFedoKYLnWh/Id84uzbzMUYRBDL
	 ODMMeHOe6XmJcjLnnpNJku8WmFGgI1lxNC6s1+or73S2Oj71BWtAknrFPjOY4bTpVAuSO
	 F0XPwZixu7vgaovlzbEewOKqOI0P6gsZdfkvuzzpPM1BLIja9ib/ikhoAFzEh/evnm5Fu
	 FwehKtkgdBjPZh7Qb81Q9fXoxv2rZSsFZ34Beput37vBjeZDtBD9y0gEf5FqPJTPIZNAu
	 91akJfumPDyEtR6eTiSy+1qDS+y1rtHUad4X+PbX4GVKBbVq7PKIAmJlBNenfb/3RNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Eojv0sDIOMQvNPLbjolPls9ZbXFX20LvLQsLkIc9//E=;
	b=QsdZx91ac/dY0KsatT+ui7j3zLYWgkLkiDuM0pP4BUQkgq7B7ffSxIf21E8wd+4dtIHh
	 8VYhUp1ape59W4sfPTKJRTGiW92WqoQCssvp2mYDi6gBNvNAcRjcdeni/jUTWbR5S6jTH
	 w0MMTqw3dPu3AkxijpUWSz9u2Did/4AfJJb8KIhSgGTmhZBD4CNZ76bgXAAyD0ISOADsv
	 Bbe5iDlt7EvOo3CAgimd0xgxiP1MAGvmfA4m36rKKc0H6xWmZFIEPhp9PN45m/12xosU1
	 w7aW4vBwVxiTamn8feMoJz8hJ6uCvZ08AlGDqnBBIionbHyuLl4Rp+CCR2tFoKLo3uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cq78VI9r;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E3E0606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E3E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cq78VI9r
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so972772a91.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 01:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798017255; x=1798622055; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Eojv0sDIOMQvNPLbjolPls9ZbXFX20LvLQsLkIc9//E=;
        b=cq78VI9rU97jZQRpOQEQ1+Dl4nYfJMXLTrlJA4ty9GDdaNuBzAJBOnh9nHWHoL2O8L
         6FFoTtDpIbq6mKc8Z8chx5eK9ssJQs1wFOD4eoeAzO64W2YsRsFUEwLELN/VAvYwXRvl
         vicwUNEvD9zetLKLe3pYkLwTKyhl1gE6n+B7Ql/yRuaf27WjyUpu/j32MhkyzDl1CAyh
         5iMkKwVfItW7WGqYJt+TQQE6xTiFWnH4U4HZln4+ywkDah6QFbY8lbp8SRS8WuA/wScu
         mYtfRCsruRL9Va8kdHqJ4X1Rr6x0oWmyufwgs7p/V8DTHiqP+qvRkyg0Mtw3N9Ne2Key
         NQGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017255; x=1798622055;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Eojv0sDIOMQvNPLbjolPls9ZbXFX20LvLQsLkIc9//E=;
        b=AmxmxzVKl99vt4Nehu9yyWnhAk2SeLPqkyob1voDQ8jIZvf0NJOOydQibjIgBQ3RsM
         A4thl7yYJhgFtpggKo5BA3sGB+x/iCPtINGU0b58IVz2tglxOVUvhpoJhZv2p+44iG2e
         BstcrdLH16dihQlzLUBsFDGwnyuSWIZ+Qy4QvVesZrfVMnr+KcnBAlSV98UJMuY4pKv9
         8EacxM9GarGEAcWWdScofo1y9C2ecrKTWvio7BYUxueXI0Tj1p5AeOeROm6t4dtoLIWJ
         bD84D5swCKyFjh+hrbuPjUXlpr2wx4zpQbsxzsBWYESelYbZ/kizcf69ACb/U44NB4Vx
         iz9A==
X-Gm-Message-State: AB4q+uHuQbphI5TJ2eoTSI+FBY5iMJsUUHwkUOfb6VWZmNxezRBC9rJn
	hYy829bavioUL+EqJYJWqStvlpvJWsNCkCa4SUpQ4lju60gb6pZ+YYkYgqbICg==
X-Gm-Gg: AZFdTZdkdCZiCPwOHn+BMbiu/Y7jxL55yqJO9qN8euoSPTdqK3jCrVhm2kQbDV2u+qx
	/Sb2sK89uI/tCXa3+nFAWhf0ev/Mca3fv1igLxE8ERsKIr5XUmawbdEffMLkzhtRg0PF6mYlRnW
	TJE1iSyHKg/kSN10Ak+OaR2/GBaCaH86BBaFE4LS/4G32tnADUGyDWf9SU9wHohDEqrsw4I232z
	zKgtP02/SA7HPBfnlaa/T2RbVusHFHmTU66NvfqAbOxnmm0DPD5UdeF7k3YTnPdWjCqx/N76r0y
	gUTILjyma4xfvii0pGDX58N1lCHeYbTiKGEhES56ZPOQTiOXlGE0k/Hwr0GnrezkMeTx2emM04r
	JFsKXXw4My+VTb1tTqzfmjz0ZZlqWp9RfNd4taI9ywi4XhA8i1PxpZW9m4iPqa9itI9mvwOerFC
	qhZ26egDh3ooCvuNYRaSmK//1Q2GpDqqW8+7/HVVpEjpWK7eg5zesYjD13+CqXl0TiPkaU7skLv
	XZmGMOpsIkX7Fe9+wRznS66xlT5MJPkK64An8leVxndjD/rIISGAeXKLF/P0wYrIvUjuDhtiJd6
	JvLIOoA=
X-Received: by 2002:a17:90b:4c92:b0:3bb:a42b:15a7 with SMTP id 98e67ed59e1d1-3bbbb0e7ea6mr4101582a91.13.1798017254703;
        Wed, 23 Dec 2026 01:14:14 -0800 (PST)
Received: from [172.17.0.2] ([4.246.119.69])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm21235049a91.1.2026.12.23.01.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:14:13 -0800 (PST)
Message-ID: <6b2b90e5.90095e73.191b0c.d8f5@mx.google.com>
Date: Wed, 23 Dec 2026 01:14:13 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5488689567283521242=="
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

--===============5488689567283521242==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] gatt-database: Restore app CCCs on reconnect
   Pull Request: https://github.com/bluez/bluez/pull/2992
   Created:      2026-12-08 08:22:33+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============5488689567283521242==--
