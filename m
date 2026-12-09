Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796792631;
	b=dIQxoGcwtpsuy5iXdL8nBVJ1OBo7ywhX9MO4pnXV4PpIFhkBd8R9uen9sdfgWZQ12bUN
	 QIM3fnT2v7fJKYzWQRRN0Qb8Ep+JQZww/klW8pB8bJeYsG+yIRY64J6stUN4nfqxrSax1
	 sZLlkDFb4b+iSgFrN+FmOytDGNXnPDfgwA9ye8jH6wnRJdDyZJmWLXbjXP7+QC1CmVw2Q
	 R5OJ58WQbnl0KQ5M8gedvQUyyk9M8drl8w323/s2ofe+KzlXj7+c8ycxCJj4i+uUb/2Px
	 WRqw5ck7Fl3pEp1b2lO23ltkK9yl+WatOZw5foJdLl/BYxgLZYnmR3j39Fva6n+fdUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796792631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=X1F+9XnD0bfV6LauGsMK25kpP87Uc28CIRT+TLcklwc=;
	b=BeEbMLVYDv/vrpLtfq+51zK6WxhF5I2PXwlMP+drdxOO9irJTiyKGupslgWMpOMGkunO
	 HihMX7fOnoJGG1vq9xqdLu8CTJHtS/opeKcanStqtGyel03AjPt03jEZIc8/bXjhV8QN1
	 PzkVKDTSGFWJBk/MW5FujMgJjj8jgUwLNhqfyze6aeSLRzyl7M/CY6UPieEKJCgutPaJs
	 tWn1Nqx7RasRZBtwS5etZwTh+egPYXoibZcZ2/HxFHgbe1fWe3fpb91GdYylU/oAa9QLJ
	 DruYqPjHdj8VHp2Qi46JGV6vPr7u670qHDoc4obU0hK8n+XhpZOovEGDrQDJoP8zNKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DT11+dVa;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA461606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 05:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA461606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DT11+dVa
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921ddd1c983so5904766d6.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 21:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796792630; x=1797397430; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X1F+9XnD0bfV6LauGsMK25kpP87Uc28CIRT+TLcklwc=;
        b=DT11+dVa8LQ/YY6AuRNPGVxHT8WqzEtzfOzbMfvsxg2gZwZoLQTRkDAnUjq/U06hAp
         S3YGcbyf/Q7ZyjhohsIcKQc4AQmElnvts72x6H+WrUWZlc8FxN1abvL7zFJO3FXuzHV+
         PQa+TB96VBSTmcIrBN4yFLp0GeiYtwhaDR5WqLqutwpgchvZXi67oK0MLoD1PI4amOWU
         Z6BxvHMNlzk8o2aSkLspZApuLBL7fokh7uMthBB2QRTGgBPGjApP4NDHVexpjNGCQDfb
         ONPS6q3oEC6mEp4Z0bLSFHFSUFn7N42bmwFQXajnN2xeylhfkbGwz4p7JuiWCXSSI/a+
         IjTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796792630; x=1797397430;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X1F+9XnD0bfV6LauGsMK25kpP87Uc28CIRT+TLcklwc=;
        b=BaM9UKAL7f2nxgJ1rAXcQ5bni/RSViNWRsekuCGI7mYslCHnFR9jWwc17V1HXpTh/T
         tKi53UnuyIHj0rtEKpWgnu7lU8/6fAy3nB0qro4sUe5n+aefQZUeozB8IvzMk2xwmgfl
         N4hom+hwWBOyzo2Q16xgH3rYC1/sKaUVXd+/ngqRVEZOrfo0lMyZ6EqDL4Vs8crMHuqp
         XTRe0YsskcOGvqQsvIWSi6a/JSgSEWLsDouohwWhgSBcTD8w+Wtc446nr/flPYpnpHj6
         1fjrFQTQIMyxinKXvdWKOzhT8Dt+cfpH5ewDxViwwqQfCFtU+Gqz3PV7BoKhHCPz5igT
         gn/g==
X-Gm-Message-State: APuU4Z9w6copE/weCooViqm9jiEgOPd0xbHxVlKvx/6qnKd1VinMmtlF
	D27+R8RAcMA34nvOgbMOJ9z/bKf4T9frvA0PNtt9Z6i1NYtrkB1cXP21P9JVmA==
X-Gm-Gg: AZFdTZceJylG3Vkvo3may4cI1M2cEl+AFmyyVu7YNmQGZaR1pUCSno9S1lyN/zrGL6l
	tU1obPMtPNgiZ0MCWE89WG61Fa+E4M/EZPFUD0LjfNmG+b3vuHJsMxzPZtuIp41wQ1sdVCdPty3
	8AAna+YM5pNrPKctsZkNXKC3oS/2ya4CVWkcAxAuHw4mwzBagy7odcbqWluIF5nd9/8GgiTpR+R
	XsvS8k0rCMdeG4htVtqJzYSFE0A3ohdAtOt4svLY8jetJS1vAKOHrgYpWxKO8qrsWlezeE5YHM0
	6hbfWw1xU7ihDFHED0HVFmQ6P0yHB7BqeAqgun2EkW+CY31YjjBdTN18mjUMQNc9NUUlMe5A2I2
	6J6HZ8Zc94K2/fAOmDf+wuNF80yyq/+7UGxr59TksTqtR1sClruldarkL5eg4E9WjwVE0vEYIBj
	8Zx0OvRPP9WMveXBTL63ipPPDOhQPPc3uhZjq9ChHpbiIxY5VflQghoBIaRD6o5UY7sXra0Aigh
	8QDGsb2EXdjDwrWYqe76AZhETbe29rZY6PpHQdFHpXEEqXlGKvz3p2xTLfFew==
X-Received: by 2002:a05:620a:404b:b0:949:8bd1:15d with SMTP id af79cd13be357-94ac2ea793emr304327185a.26.1796792629545;
        Tue, 08 Dec 2026 21:03:49 -0800 (PST)
Received: from [172.17.0.2] ([13.92.34.148])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4426df4sm93932785a.18.2026.12.08.21.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:03:49 -0800 (PST)
Message-ID: <6b18e135.3b39db7d.257902.80c1@mx.google.com>
Date: Tue, 08 Dec 2026 21:03:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1913037934065816038=="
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
Subject: RE: [BlueZ,v2] bap: Reset broadcast source stream when ISO io is lost
In-Reply-To: <20261123163021.391908-1-simon.mikuda@streamunlimited.com>
References: <20261123163021.391908-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1913037934065816038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v2] bap: Reset broadcast source stream when ISO io is lost
   Pull Request: https://github.com/bluez/bluez/pull/2886
   Created:      2026-11-24 00:56:33+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============1913037934065816038==--
