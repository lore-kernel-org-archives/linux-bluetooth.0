Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842272;
	b=RrtubKfHKpOhXndetO6hgYvaCTaM+m9Lsj4NOJ9BRoQacLtcJ2O3JK8n9Kd+CmHocwFW
	 p8GllYu+IblWNcJZtCUyjGPHDLRjJtg3HJXwhKjX7pIQiZrIV+Ueu/rPMfkjI2GV0tcig
	 tegyFVjw0nGyPFVAWCSfIB7vHgy3JmBkO3ZyjmwoBT9mkIgeuQXvwtbWovZtxm/LB70hh
	 zQYEi1WTkrIfz2UXIjDrHXNbSSS0y14Py6Vm0qP4jMkUo39+3DhhIgVNsHBu+1q7NwuLy
	 D7fa7ms+loU/yl63rf6iCaojTxsdQu67XtNgpskilhCAadL5M70qtjOa3edF6XIorBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=/qGLV0kBCtLF0G4iCTHkgjMeoUNq1n2x8I+DBwySraM=;
	b=MNRSga1yyo69uPlAf0WvMhng7l1WkqggoMx4j4cZIX1v/IgoXnvCjZPVlm0Kh2l5kZn6
	 gDbYlBiRvIRkMbrefDDkVVdjKkNTGWPomMhqfHxlURkVGrUkl3xWTkJuR7Rk+ZP5NomGz
	 fhzf80FBzf4b/osFUQcDq2IaRp+m2nkuXynqc4vnlovCgJHzdtCOrps0/XGL/g/N9U0MQ
	 gWGIwYO8bIuD9upiDjr15WeV+64GenL6X3IYE4YILxOGjiv8BgTx32Zw3pROHv1jr7BbI
	 QndgZkfKbLLsPXHEbIueNzKb3TbX7S2wFH4VO+H7FoCBuizCtOcjkYucaBuqVEXB6Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEQkDAnv;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A36C606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 18:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A36C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eEQkDAnv
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ad099391dso562278eaf.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 10:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842270; x=1797447070; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/qGLV0kBCtLF0G4iCTHkgjMeoUNq1n2x8I+DBwySraM=;
        b=eEQkDAnvt8x9CMZXIJ4nINOmY5f8dYGbcZmfnwPlNKB70nySVdleTFYqbjD7XITvOC
         BmLkRZlHraDabblQNVfNCOoT8Qa6FeFgc5rT/4EfTfD/y1r88k1AFqY/F5aJynGSnDmI
         PadephGHBBGy6juoz3S6TD5v0sL8Fdbh2GWGsil/184DKw7my5JBv4glWEsUS51Z3/Ir
         oRVvGEticZWE8jTTLrWBUdLG0E2jXXXVlYpMsd0rVvt8rZmbwK30nmtarHLAWRq/MNSD
         IiwwEFUj+vhf4+fLBxX7O+8X9KKNlJqtpTMc29tTtxwpiYwX3pGSKtjfjcW7HOigG6Qm
         rsyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842270; x=1797447070;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/qGLV0kBCtLF0G4iCTHkgjMeoUNq1n2x8I+DBwySraM=;
        b=rEHVI1sEms9zTdMVBFCVr2cya737FBvWs8vvwL3fsiHBdpZRTf1pNyg5v3zvepIFKS
         HiRLqtzlnwUivX6WYUmaxPWW8/GjnL7GRiPAYZUCId3NqAN4fEvET8Gsyc/0QGGuNjJi
         /EfxYZo/tJVNHVQCtC9TChzhCYpv6Pu9okM89tXQqLMWmNPgbDyDtnA+VMrXH03JtxiU
         S0FIgXMyDf6rmuy7UpAQNBhJJ8V06pF/F9hHaVPfJEMcbtjZG7hrn3eSb1AOeese8I5g
         abdtt/oW5wWUOUqbupIeRozOff2rgt/WI9sEjoiBEQa/k+yPYfyMahYNVWOXqSqUfeYL
         pSjQ==
X-Gm-Message-State: APuU4Z9DXTE2Jpsv4YqN/uIEtAwPd9Z5c5zdBX8bhPg+dC9mQAo+DaxU
	siaGzFGDALkOn2NRXYXo4rgLhrnFB5FxlzILyHT/s1SK5N1q2lrYKm2YhuuqDQ==
X-Gm-Gg: AZFdTZeKxyVx+P2LxeImTJk54qBSwApvtNTB4JPic+B/6IMqxawpdcGyY4eyyzM3AQX
	xApTQKkLktZ1PACl8Q1gfpr4zvHuCzrhzkjxpxyz0uOOlsWckTrmJe35OKr4qmESoRbstGLg3ci
	uTUJo4tmJtuK1f1P6EKeU4qlchE5HYBpifkXsyOqA2e7CDuct6EWcFqFYN7dpd+FXlWlF9ld31V
	yuXAnwLxqff2+tnP+kj2G0jHatxNnKw92Z5WYV3sMZVx/oKdwYx/LlTekdcpQ0WwFZWiRdIV/4n
	Mdz3dTy21OvXMYwOpLvtZ7PV6zd4PU/gvaW6+V8OwAwfrLBc/O/oZWU0eTqM8MOr92wIZuq10kk
	k/iJaj0P7oG0ttkIHsiNVYseoCFSI7bV8wBTGDE/rqH3ufEsHe4ggGHorp7xIAAZWVxPl/1gSjq
	ycGQBsR4rpzkEtWVf794uBjhhbHp1IaWDLoBlE8TN715AuUzCQFsv3bfKKkJsAVe5x+ihrqkQ0B
	qXIjz7xDBM4gAU1FeC+LDqv8Fn+2NPNAaoZe+YOcSl0h8a2Xkl7cH8bBFavTA0=
X-Received: by 2002:a05:6820:c446:10b0:703:27e0:354 with SMTP id 006d021491bc7-71c29c5dfd0mr1879541eaf.66.1796842270331;
        Wed, 09 Dec 2026 10:51:10 -0800 (PST)
Received: from [172.17.0.2] ([52.248.40.118])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4b9e7af03sm2488444fac.2.2026.12.09.10.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:51:09 -0800 (PST)
Message-ID: <6b19a31d.051c5103.75718.b311@mx.google.com>
Date: Wed, 09 Dec 2026 10:51:09 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2836382536129715863=="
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
Subject: RE: [BlueZ,v3,01/10] avrcp: Fix not checking browsing PDU parameter length
In-Reply-To: <20261124092833.1191053-1-simon.mikuda@streamunlimited.com>
References: <20261124092833.1191053-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2836382536129715863==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v3,01/10] avrcp: Fix not checking browsing PDU parameter length
   Pull Request: https://github.com/bluez/bluez/pull/2895
   Created:      2026-11-24 10:37:51+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============2836382536129715863==--
