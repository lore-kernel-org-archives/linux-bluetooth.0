Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796013430;
	b=FuQ/YXzFEUIRDVh7AZ6AnjqYvMn5RYwU4HAxiAazv/Xc8KnPzDMLdv0RL1KIXchVpY5Z
	 Fe64BS8P4m7c5C0pQQyoXAcAgi5tZIVPxbvkmcX24gVOQpWPL8cmEBDmL16sMKoQINSgD
	 3QUV9/TOgMUeL7tB9ioCm6QQrvVZRLNvxY74gGBnAtc6mIw1/eHC7fAkJqfLX9+do9IoD
	 9Ppsqd0Uf2kzw6tInyaO3/ZCjZFxig2RggVeQbosoujx5VFIBRxzSZtlasy6IOBfQ0yP8
	 pEA+DUyHpipZ1xwnCVUx3a8CI5Mn88qVZWRoDK4/h7Q1Q6VqLlOYV8Js/t6/jJeSdjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=u/aWub8zvE7qOLyXxFR88QzevVGmcJCfG0dVX9OWeyo=;
	b=tPMRANORgWqafT2fl5o5Y7yTcZLxaAx1agQsThCoRbigUxn5qRz663zDPsaNP3yn+Ng3
	 m3W7jID9RVy1BtmJN6p9VMKLlaZCGTS2oclqPqIxZRWDjioU1th8dvo7069BnzDRIA5wg
	 bL5BoFop+QxiwIL5HqaK8opG9uNuvEGQOT+xHjPU5DGzCVpt9776zkSJafZUSQsG3LfB/
	 PweXQnSUr0s1UW0lcFhyltgRind7iZDDckSO9Vs/vteQVZHFgXpAdS+OR44Gsf00CyDR7
	 4c/QkBplxq/9a8Ti7FDEw2EJEYOMKV8ZpJ3wx/e5QcOHV0TJh/QzKqF7Ps4QZRoYKGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVzCqr57;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B8A606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 04:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B8A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVzCqr57
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5365f9a04c5so94726311cf.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 29 Nov 2026 20:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796013429; x=1796618229; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u/aWub8zvE7qOLyXxFR88QzevVGmcJCfG0dVX9OWeyo=;
        b=ZVzCqr57howbKUfY17MAbn4cROZPlQeyKgbjPvSZP/irVW77DuAopDQxc30GafYkWp
         K3Mg53o9/mqxVcx7DlesEofIR6gW4XsvP0G2smbO31wHa4cLBIdmyp679KWmcffRbvWe
         b9s+MLsIBeJPWxCxZ0iaSDeUQ2ymCBOLpEfD8taXq1csR7k3wkXb+zIdVReowcQUkc1h
         cekP4CqkN6yw0MflU40qe55M8IpVrLiK4IxiECWYAL41//qvAIPNVrIsGA+QlnSTKWOt
         Heb+xN9314ESDeOPyrZYraUHdq1qynXg2LeAV8U+3ICSnZM07DjQhdSKHmu2dJlDsrd2
         M3dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796013429; x=1796618229;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u/aWub8zvE7qOLyXxFR88QzevVGmcJCfG0dVX9OWeyo=;
        b=cP5RfBkfKq7KDCkK/hXlOybMm9myadwklIIB0Qu4uU1z/f5EpytHXSnljyxLrtWNXM
         j0Ht0IWAkPk0W/nQyOE3nGXxqpo4Zm+n1xjNibVaGMI9URKjuR13z9KvD0hpoP2EzKwQ
         x/NlWCNS2V6k4NdrvX+oroh8zyFqm19tkBwF/kHnxWqMHXvzXmtddAduVMUk4kCwq1w/
         HSOI2AyUR8+WttnYQybJ1iEDMB32l1eWkjGsmwWjaRW+vxbeZZh9q3res4/vBRerFNu/
         yki44sWMAk3DDXpp7WUAnowEIDKfBF/ApE333r7HLKdLYPUFGd5jkxkc8wMGC0Co0abk
         WN7Q==
X-Gm-Message-State: APuU4Z9yozlagcpw4XubwMknKgWk+XGZcjNCpfe6xuF56uHkMbanAUGT
	e5IDo7D4YJ2yoHfs1R28z8RkQlVMMB1p6ODolCuC/h5eNUIOenuNjvDfCP2PlQ==
X-Gm-Gg: AZFdTZdxM415IGerqO75gJG4Q48EhWNjxmNnf4+8ZPjYuH+IK1rwGULANQN01udUClX
	Cc+LhJ9LeBKsETsQ1FYOAuOpcSrRVv3fXFWsItHXUHAmAv939aJAeo6mzhm3gbNjDUf8vV4bf5x
	qU8tzjhNJHX5dzOE4ebRhXKFuAMAttEBmrZ+q9nZRIwxURW9SVzmwgQ10iq32z5ThUtYEOswHKE
	YMiUrgz3vzUK5b23ENLByPpWJYl9KPe2flm1wDxtoZkcRQ1tZ5uVcxKNropZHc1qU8EyaS9UJqB
	mq278Wrrs8upzWXyfBTnFq0IIuqQqA8cQGHVnkqSPKBpcSOVrxLWEiflDZpzjGkJFXm5yr8Acnd
	/WlCxXZLw43EjchQ55qbu9aMZmSXNO6GEeNtKqKRTfieSEiWKBdGv0dtT7IKkDwAR+uKmg4lhPT
	o2rubRMDM1j2qXCuNhSuuDvBGKNpQkXw28dpOCyW5nT5GH/Lh5Yr1h6wKtbjdAWKw+wrk9Hkowf
	Bs2dO+YAncj1C3+Ov1+gOD3HKALc7buWhRD8ZkaGGkERp5bkYp7L9KkNVqywkZOQ711vTkJF2FT
	j40Haes=
X-Received: by 2002:a05:622a:a0a:b0:535:2314:6280 with SMTP id d75a77b69052e-55d76a1d85emr590824981cf.17.1796013429224;
        Sun, 29 Nov 2026 20:37:09 -0800 (PST)
Received: from [172.17.0.2] ([48.214.54.58])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b456csm288834876d6.13.2026.11.29.20.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:37:08 -0800 (PST)
Message-ID: <6b0cfd74.469c5dfe.213726.12dd@mx.google.com>
Date: Sun, 29 Nov 2026 20:37:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4407204892266317340=="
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
To: linux-bluetooth@vger.kernel.org, junzheyu1@gmail.com
Subject: RE: [6.6.y,v3] Bluetooth: hci_core: lookup hci_conn on RX path on protocol side
In-Reply-To: <20261130041916.132-2-junzheyu1@gmail.com>
References: <20261130041916.132-2-junzheyu1@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4407204892266317340==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: include/net/bluetooth/hci_core.h:837
error: include/net/bluetooth/hci_core.h: patch does not apply
error: patch failed: net/bluetooth/hci_core.c:3798
error: net/bluetooth/hci_core.c: patch does not apply
error: patch failed: net/bluetooth/l2cap_core.c:7752
error: net/bluetooth/l2cap_core.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============4407204892266317340==--
