Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718250;
	b=cV0yBKx2WXWW4TTNVSyVAG3yH5G7WJulvCsO8DZHAheA1q3xGF1V3qjwvBbHew0p25EW
	 aIXmgxbBV80nTXabZsxYDOmY5/rJ6GdFH3qvSXdgankIpEWCfplvrzMZNjgj/pAl0n7dd
	 uZmfq1sfkJKIZfrM1dQmnaLIJh2jatDth5dha6qy89jZQJtM+HjlNdwBudSnYWoX1URuv
	 nzo/aayddPz6As6jBuC6xqub3RQB8AkaMlJNkusA0qaiXz/p/yB3Sr18VCAqfTmh3+Vou
	 Iu8jJ8ipBciEltlpxArh4cH+YfGRcX9zFj+dUxDDDnUcXBQfW3T2FjXo38ieJnaX+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=q03kC5T+XNFZ7hi10xk3p6Nev+EsEkLw2PbOOxZuLr0=;
	b=Ht2RWIInZivUk+7h34iHyaZ9viFZLsWmUJaqA148q0QIZ99m6wewHOPyAPFn+n2q90/d
	 2BgJQC+31jhykrCvMU8MDcRoDuDuugIrtL26g0gfDNQ7jElkXuZu0dEXYCAOq66tWFsIX
	 FuQQ+nmPutO/gXfi3WT83wKcSrjfTlGePjz/bGSOCeX1Lsc2F2GkpF87c+hosrWMWS2r2
	 eNx48Tq+mIuo3ZaVHG2Fr0+d1kBXoYtR8Fh0C5jNBRZUtq5wfZGPT+f0VKg1dfskSr+7G
	 l/A5DCF3HAExJeWAjy65MUEvqNyymz60yit/UCh30pO829Ki0L98m81hEXOd7q308UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjKi+AoC;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC379606A683
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 11:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC379606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjKi+AoC
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-720bbdbdbfbso4305859eaf.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 03:57:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798718249; x=1799323049; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q03kC5T+XNFZ7hi10xk3p6Nev+EsEkLw2PbOOxZuLr0=;
        b=IjKi+AoCFMp9NIdUH++9rsDAeqpEVkDVZ/uVUo0LDozW2ZGGaVIxm5iSnaJpOx5LKe
         8yetKyPtEMmXAxSRdyWGF8hAJ5Ni4aVYojcJPDR85kWsUT5ddW5bYkaSgJzKpqv9wt4r
         dmoS5HKdtIU7lU291onpQh6E+6JBQx7bX4Lx8CpKaHY3pjg39ag0aa70BfgTjjiL5u/g
         yi+yifmTm26nrTMFi6PZhelv1v35B+9mPY3U8jK4S9RL8ToeaFPV+xrqj/wV2iRHfW0I
         aul0+T6tPvRj0v8j6bRSlUXD/2mcfu6b8i/UIxHOVeou52/tq9w75qOcE9H3Qs/zeZME
         IZPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798718249; x=1799323049;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q03kC5T+XNFZ7hi10xk3p6Nev+EsEkLw2PbOOxZuLr0=;
        b=PVdU2uCNAjCiFvqrkiq7mxFEOpY5YS+Z3ytcljF/anTKAuVQNh4Wv5S5fbMioQHXtF
         qAMCbBuP4H/PquQfhPzsXCUr3FVXlmQZMegkXSfsToXUJuExEBQNxUGHxwayRMC9E9nU
         yGKwTmfS23vjuf6F/8oPQ5ome0qLjBVigc3WgZjSfbcFqqPinBDayzXjUSaeVToTe9VW
         4p1YH29v+mnTmG4VVQ38/KiyPkqL7au87sODK6IFqLICcj6m8JKhYKiEIbiO+GNsWWAT
         7+q7OhqNhxkLashvDljkohfhn4/OWyFd/7UcMkPKGPZ3/7R8ohyOLWRYC675qcSONU4k
         r+eA==
X-Gm-Message-State: AB4q+uGLnTd1cGsWEYdUJDZ62vEIvNL3JshKI8/atd/FARE89J4dt+mA
	OEW4haHen9aVvw3JFXFZzrAxjwol4MQvPbwpcDpZbjjAlcQI/qaOmMAPrx2SKA==
X-Gm-Gg: AZFdTZdIOaW/L8uVlzQuIVt8IIEtBfQAcYwig8HJINrV6wDtmUIhih9v1uv2r/BbfvN
	nCyOqwv8RGfbeSAWZUqhMnVXtPaY5cZADaNjShiXDMrNjkWVd0IpFPQsxODMFXKpo0bFFfoBUJ3
	Iz122WgWDvVIjh3OU94G46IyocPqWPCLuIFXpbfmgFNlyr629lg/ShcfdNWsalUQiH9op7j1FLZ
	jEqClCdVdAh0USXJq5j73+X5pcMwzWaM/H1upWrzqx8mBLh10Qxk7cEeVuM3UTl7CQ4YZZTNJOr
	EIjcUMrBpo3fKDwDcWkpGnADit47o7/dU7F/LRrjErei6guvlQ9KuYTPTXKarKkUP6zDlc0zy4L
	vkyS1nUwU7H2/7tI0gTA8ra4elsm0sNdPvj9ueuXJ1BFlDgh6OVYmZUV655+ovE9ULj8Nlu7dYT
	1TnkRqPTM5RRSoFTDfpoWnoGdwl61YQ5vlFH/Tq6pBzPAauhfXxLhocgpSSh5ROQ5Ena69ysIkf
	p95+qnBPXRPXfs/VrhG1ulEoQg9Sh7bw+pM4hLlWNKjg87vNrdn3ZK6sFjoRqpFAM96sk/1P+Xw
	vhBdXh1nCg==
X-Received: by 2002:a05:6820:f04:b0:71a:e389:925d with SMTP id 006d021491bc7-73ac7e903dcmr21333508eaf.74.1798718248837;
        Thu, 31 Dec 2026 03:57:28 -0800 (PST)
Received: from [172.17.0.2] ([20.125.230.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a89f9c8sm28339899eaf.12.2026.12.31.03.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:57:28 -0800 (PST)
Message-ID: <6b364328.054ff420.29bbc7.300a@mx.google.com>
Date: Thu, 31 Dec 2026 03:57:28 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4366763653295490531=="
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
To: linux-bluetooth@vger.kernel.org, jacopolabardi@gmail.com
Subject: RE: [RFC,bluetooth-next] Bluetooth: SCO: Allow a 12 ms first attempt for transparent eSCO
In-Reply-To: <20261231094340.146050-1-jacopolabardi@gmail.com>
References: <20261231094340.146050-1-jacopolabardi@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4366763653295490531==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: net/bluetooth/hci_conn.c:483
error: net/bluetooth/hci_conn.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============4366763653295490531==--
